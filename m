From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Mon, 09 Feb 2026 02:24:11 +0000
Message-ID: <482877.rc2780314379@nixpkgs.nixlore.dev>
In-Reply-To: <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2780314379
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
> @@ -0,0 +1,216 @@
> [...]
> +      };
> +      "riscv64" = {
> +        arch = "riscv64";
> +        outSuffix = "ReleaseRISCV64";
> +      };
> +      "x86_64" = {
> +        arch = "x64";
> +        outSuffix = "ReleaseX64";

It would be great if we could support non-release builds as well.
