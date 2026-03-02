From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.furo: 2025.07.19 -> 2025.12.19, allow use of nodejs to be overridden
Date: Mon, 02 Mar 2026 00:08:08 +0000
Message-ID: <484157.rc2870032654@nixpkgs.nixlore.dev>
In-Reply-To: <484157.rc2869918275@nixpkgs.nixlore.dev>
References: <484157@nixpkgs.nixlore.dev> <484157.rc2869918275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484157#discussion_r2870032654
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furo/default.nix b/pkgs/development/python-modules/furo/default.nix
> @@ -14,11 +14,12 @@
>    sphinx,
>    sphinx-basic-ng,
>    unzip,
> +  useWebNative ? (lib.meta.availableOn stdenv.buildPlatform nodejs),

Right, the builder needs to be able to run nodejs.
