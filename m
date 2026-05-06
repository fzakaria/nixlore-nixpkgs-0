From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Wed, 06 May 2026 23:40:09 +0000
Message-ID: <494239.rc3198147252@nixpkgs.nixlore.dev>
In-Reply-To: <494239.rc3198007786@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev> <494239.rc3198007786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#discussion_r3198147252
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-umd/package.nix b/pkgs/by-name/tt/tt-umd/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  tt-logger,
> +  cxxopts,
> +  nanobind,
> +  hwloc,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tt-umd";
> +  version = "0.9.3";

Done + bumped to 0.9.4
