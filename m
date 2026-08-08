From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: update llvmPackages_18 -> llvmPackages
Date: Sat, 08 Aug 2026 15:29:10 +0000
Message-ID: <541928.rc3740962874@nixpkgs.nixlore.dev>
In-Reply-To: <541928.patch.d458d7d378ee@nixpkgs.nixlore.dev>
References: <541928@nixpkgs.nixlore.dev> <541928.patch.d458d7d378ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541928#discussion_r3740962874
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -1,14 +1,14 @@
> [...]
>    lib,
> -  llvmPackages_18,
>    fetchFromGitHub,
>    makeBinaryWrapper,
>    which,
>    nix-update-script,
> +  llvmPackages_22,
> +  llvmPackages ? llvmPackages_22,

this will become `pkgs.llvmPackages`, not neccesarily `pkgs.llvmPackages_22`
