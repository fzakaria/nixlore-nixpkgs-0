From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installShellFiles: Add nushell support to installShellCompletion
Date: Mon, 04 Aug 2025 15:34:28 +0000
Message-ID: <428168.rc2251852914@nixpkgs.nixlore.dev>
In-Reply-To: <428168.patch.23d3a000714d@nixpkgs.nixlore.dev>
References: <428168@nixpkgs.nixlore.dev> <428168.patch.23d3a000714d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428168#discussion_r2251852914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -162,6 +164,7 @@ installShellCompletion() {
>                  ?*.bash) curShell=bash;;
>                  ?*.fish) curShell=fish;;
>                  ?*.zsh) curShell=zsh;;
> +                ?*.nu) curShell=nushell;;

```suggestion
                ?*.nu) curShell=nushell;;
                ?*.zsh) curShell=zsh;;
```
