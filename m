From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Fri, 22 May 2026 22:37:29 +0000
Message-ID: <519925.rc3291490343@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#discussion_r3291490343
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-drv-env/default.nix b/pkgs/development/python-modules/nix-drv-env/default.nix
> @@ -0,0 +1,39 @@
> +{

Are we sure this is the right PR for this level of experimentation?
Maybe introduce the package first in a standalone PR where it can receive the reviews and discussions it deserves.
I'm pretty sure @.mweinelt and/or @.dotlambda 's opinions would be very valuable for instance.
