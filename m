From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixtool: init at 0-unstable-2025-07-07
Date: Sun, 27 Jul 2025 07:48:51 +0000
Message-ID: <428699.rc2233837480@nixpkgs.nixlore.dev>
In-Reply-To: <428699.patch.d54a67f53170@nixpkgs.nixlore.dev>
References: <428699@nixpkgs.nixlore.dev> <428699.patch.d54a67f53170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428699#discussion_r2233837480
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixtool/package.nix b/pkgs/by-name/mi/mixtool/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Helper for easily working with jsonnet mixins";
> +    homepage = "https://github.com/monitoring-mixins/mixtool";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ arikgrahl ];
> +    mainProgram = "mixtool";
> +  };

```suggestion
  meta = {
    description = "Helper for easily working with jsonnet mixins";
    homepage = "https://github.com/monitoring-mixins/mixtool";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ arikgrahl ];
    mainProgram = "mixtool";
  };
```
