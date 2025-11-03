From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.directories: 0.6 -> 0.7
Date: Mon, 03 Nov 2025 14:36:35 +0000
Message-ID: <458098.rc2486705444@nixpkgs.nixlore.dev>
In-Reply-To: <458098.patch.f3eb29e4be6f@nixpkgs.nixlore.dev>
References: <458098@nixpkgs.nixlore.dev> <458098.patch.f3eb29e4be6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458098#discussion_r2486705444
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/directories/default.nix b/pkgs/development/ocaml-modules/directories/default.nix
> @@ -35,8 +35,11 @@ buildDunePackage rec {
>        xdg-user-dirs on Linux, Known Folders on Windows, Standard Directories on
>        macOS.
>      '';
> -    changelog = "https://raw.githubusercontent.com/OCamlPro/directories/refs/tags/${src.tag}/CHANGES.md";
> +    changelog = "https://raw.githubusercontent.com/OCamlPro/directories/${finalAttrs.src.rev}/CHANGES.md";

```suggestion
    changelog = "https://raw.githubusercontent.com/OCamlPro/directories/${finalAttrs.version}/CHANGES.md";
```
