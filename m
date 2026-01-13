From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvma: init at 9.8.94
Date: Tue, 13 Jan 2026 05:34:57 +0000
Message-ID: <479316.rc2684895792@nixpkgs.nixlore.dev>
In-Reply-To: <479316.patch.5b14725aa263@nixpkgs.nixlore.dev>
References: <479316@nixpkgs.nixlore.dev> <479316.patch.5b14725aa263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479316#discussion_r2684895792
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvma/package.nix b/pkgs/by-name/li/libvma/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  rdma-core,
> +  libnl,
> +  libcap,
> +  fetchFromGitHub,
> +  stdenv,
> +  ...
> +}:
> +stdenv.mkDerivation rec {

Consider using `finalAttrs` instead of `rec` here. I believe this is the "standard" now insofar that this is what I see for new packages.
