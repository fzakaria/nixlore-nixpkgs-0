From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Sun, 05 Oct 2025 20:45:33 +0000
Message-ID: <445078.rc2404660363@nixpkgs.nixlore.dev>
In-Reply-To: <445078.rc2378081107@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.rc2378081107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2404660363
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vclab-nexus/package.nix b/pkgs/by-name/vc/vclab-nexus/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  corto,
> +  glew,
> +  llvmPackages,
> +  vcg,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vclab-nexus"; # nexus is already taken

I hadn't thought of it, thanks ! :)
