From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Thu, 09 Oct 2025 11:57:57 +0000
Message-ID: <449925.rc2416543514@nixpkgs.nixlore.dev>
In-Reply-To: <449925.rc2414651101@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev> <449925.rc2414651101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#discussion_r2416543514
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raspi-utils/package.nix b/pkgs/by-name/ra/raspi-utils/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  dtc,

Added gnutls unconditionally
