From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 03:28:02 +0000
Message-ID: <437976.rc2309035569@nixpkgs.nixlore.dev>
In-Reply-To: <437976.r3167221370@nixpkgs.nixlore.dev>
References: <437976@nixpkgs.nixlore.dev> <437976.r3167221370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437976#discussion_r2309035569
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = with pkgs; [ alsa-lib ];
> +
> +  meta = {
> +    description = "Prayer time CLI to remind you to Go pray";
> +    homepage = "https://github.com/0xzer0x/go-pray";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ _0xzer0x ];

```suggestion
    maintainers = with lib.maintainers; [ _0xzer0x ];
    mainProgram = "go-pray";
```
