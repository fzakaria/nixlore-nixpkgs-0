From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roots: init at 0.4.1
Date: Sun, 25 Jan 2026 02:48:13 +0000
Message-ID: <483433.rc2724797580@nixpkgs.nixlore.dev>
In-Reply-To: <483433.patch.08db3b3aaf14@nixpkgs.nixlore.dev>
References: <483433@nixpkgs.nixlore.dev> <483433.patch.08db3b3aaf14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483433#discussion_r2724797580
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roots/package.nix b/pkgs/by-name/ro/roots/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +  nix-update-script,
> +  versionCheckHook,

nitpick: these generally should be in the order that they appear in
