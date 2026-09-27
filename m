From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prideflag: init at 0-unstable-2022-08-10
Date: Sun, 27 Sep 2026 16:06:37 +0000
Message-ID: <566770.rc4116014425@nixpkgs.nixlore.dev>
In-Reply-To: <566770.patch.738953713c09@nixpkgs.nixlore.dev>
References: <566770@nixpkgs.nixlore.dev> <566770.patch.738953713c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566770#discussion_r4116014425
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prideflag/package.nix b/pkgs/by-name/pr/prideflag/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Print pride flags on the terminal!";
> +    homepage = "https://github.com/CharlotteCross1998/prideflags";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ emo-mruczek ];
> +    mainProgram = "prideflag";
> +  };

```suggestion
  meta = {
    description = "Print pride flags on the terminal!";
    homepage = "https://github.com/CharlotteCross1998/prideflags";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ emo-mruczek ];
    mainProgram = "prideflag";
  };
```
