From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: nixos/test-driver: expose as a python library
Date: Sun, 26 Jul 2026 07:11:20 +0000
Message-ID: <543820.rc3651982363@nixpkgs.nixlore.dev>
In-Reply-To: <543820.rc3615420106@nixpkgs.nixlore.dev>
References: <543820@nixpkgs.nixlore.dev> <543820.rc3615420106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543820#discussion_r3651982363
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11753,6 +11753,10 @@ self: super: with self; {
>      nixl = pkgs.nixl.override { python3Packages = self; };
>    };
>  
> +  nixos-test-driver = toPythonModule (
> +    callPackage ../../nixos/lib/test-driver { enableRuntimeDeps = false; }

Ideally we move the driver into pythonpackages completely?
