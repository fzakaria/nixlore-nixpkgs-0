From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Sun, 21 Dec 2025 18:11:22 +0000
Message-ID: <470774.rc2638007019@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2638007019
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -232,14 +217,17 @@ let
> [...]
>      stripRoot = false;
>    };
>  
>    brokenPlugins = fetchurl {
> -    url = "https://web.archive.org/web/20250509141038/https://downloads.marketplace.jetbrains.com/files/brokenPlugins.json";
> -    hash = "sha256-FzYANZSTasCdVEu9jLF1+2PEH8SadUddaIaec5vhKH8=";
> +    url = "https://web.archive.org/web/20251129133142/https://downloads.marketplace.jetbrains.com/files/brokenPlugins.json";
> +    hash = "sha256-PUnSxLFkavhwrWNGyZmpy9IrKZ7F1TBeXqiB5VcM5tE=";

Locally, I see a hash mismatch:

```suggestion
    hash = "sha256-Q46zOp5HiY7R8OV3odz5kOybKaLKhzb9rrxnUtEFNZo=";
```
