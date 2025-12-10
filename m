From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Wed, 10 Dec 2025 16:43:39 +0000
Message-ID: <466509.rc2607427521@nixpkgs.nixlore.dev>
In-Reply-To: <466509.patch.73d9a608e5d3@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev> <466509.patch.73d9a608e5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509#discussion_r2607427521
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshtastic-web/package.nix b/pkgs/by-name/me/meshtastic-web/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchurl,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "meshtastic-web";
> +  version = "2.6.7";
> +
> +  src = fetchurl {
> +    url = "https://github.com/meshtastic/web/releases/download/v${finalAttrs.version}/build.tar";

Just asking: Have you tried building this from source with `buildNpmPackage`?
