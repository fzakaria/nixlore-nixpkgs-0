From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 11 Dec 2025 22:20:52 +0000
Message-ID: <451424.rc2612260816@nixpkgs.nixlore.dev>
In-Reply-To: <451424.rc2607286754@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev> <451424.rc2607286754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#discussion_r2612260816
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -0,0 +1,49 @@
> +{
> +  lib ? import ../../lib,
> +  trace ? false,
> +}:
> +
> +let

Need that because the file could not see the nixpkgs it came from; changed it now to directly come from the `$src` in make-tarball.
