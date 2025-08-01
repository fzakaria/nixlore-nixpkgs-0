From: "3442" <3442@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] force-riscv: init at 0.9.0-unstable-2023-10-17
Date: Fri, 01 Aug 2025 16:42:56 +0000
Message-ID: <429179.rc2248416204@nixpkgs.nixlore.dev>
In-Reply-To: <429179.rc2244224187@nixpkgs.nixlore.dev>
References: <429179@nixpkgs.nixlore.dev> <429179.rc2244224187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429179#discussion_r2248416204
X-GitHub-Login: 3442
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/force-riscv/package.nix b/pkgs/by-name/fo/force-riscv/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  python3,
> +}:
> +let
> +  pythonWithPybind = python3.withPackages (py: [ py.pybind11 ]);
> +in
> +stdenv.mkDerivation {
> +  pname = "force-riscv";
> +  version = "0-unstable-2023-10-17";

@Iamanaws Sorry, I missed that. I have fixed it now.
