From: "albertlarsan68" <albertlarsan68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig-cuda{,-mo}: init at 6.22.1{,-mo1}
Date: Thu, 11 Sep 2025 13:03:55 +0000
Message-ID: <441494.rc2340760755@nixpkgs.nixlore.dev>
In-Reply-To: <441494.rc2340734587@nixpkgs.nixlore.dev>
References: <441494@nixpkgs.nixlore.dev> <441494.rc2340734587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441494#discussion_r2340760755
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmrig-cuda-mo/package.nix b/pkgs/by-name/xm/xmrig-cuda-mo/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  xmrig-cuda,
> +}:
> +
> +xmrig-cuda.overrideAttrs (oldAttrs: rec {

This is a mirror of how xmrig and xmrig-mo are done, but I'm open to try another solution.
