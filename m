From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 12:55:22 +0000
Message-ID: <438559.rc2311931578@nixpkgs.nixlore.dev>
In-Reply-To: <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311931578
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -87,6 +87,37 @@ let
> [...]
> +            "lib/tests/modules/merge-module-with-key.nix"
> +            "lib/tests/modules/test-mergeAttrDefinitionsWithPrio.nix"
> +            "lib/tests/modules/types-attrTag.nix"
> +            "nixos/modules/misc/documentation/modular-services.nix"
> +            "nixos/modules/profiles/nix-builder-vm.nix"
> +            "nixos/modules/system/service/portable/test.nix"
> +            "pkgs/applications/emulators/wine/sources.nix"
> +            "pkgs/development/compilers/corretto/mk-corretto.nix"

I assume the linked issues apply only to the file immediately after the comment.

Should we make that clearer using blank lines and grouped lines? Should we add comments justifying why the _other_ files are excluded?
