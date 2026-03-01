From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.furo: 2025.07.19 -> 2025.12.19, allow use of nodejs to be overridden
Date: Sun, 01 Mar 2026 22:56:21 +0000
Message-ID: <484157.rc2869935838@nixpkgs.nixlore.dev>
In-Reply-To: <484157.rc2869918275@nixpkgs.nixlore.dev>
References: <484157@nixpkgs.nixlore.dev> <484157.rc2869918275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484157#discussion_r2869935838
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furo/default.nix b/pkgs/development/python-modules/furo/default.nix
> @@ -14,11 +14,12 @@
>    sphinx,
>    sphinx-basic-ng,
>    unzip,
> +  useWebNative ? (lib.meta.availableOn stdenv.buildPlatform nodejs),

I just moved the existing conditional so I'm not an expert, but looking at https://github.com/NixOS/nixpkgs/pull/473963 it's indeed a build time thing.
