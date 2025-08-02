From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: init at 1.0.0
Date: Sat, 02 Aug 2025 18:52:22 +0000
Message-ID: <429561.rc2249356205@nixpkgs.nixlore.dev>
In-Reply-To: <429561.patch.2d600db3aff6@nixpkgs.nixlore.dev>
References: <429561@nixpkgs.nixlore.dev> <429561.patch.2d600db3aff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429561#discussion_r2249356205
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +# versionCheckHook,

Should remove the version check instead of leaving commented out. It’s trivial to readd at a later date.
