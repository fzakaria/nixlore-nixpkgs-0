From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bork: init at 0.4.0-unstable-2025-04-18
Date: Fri, 08 Aug 2025 04:48:03 +0000
Message-ID: <431913.rc2261924453@nixpkgs.nixlore.dev>
In-Reply-To: <431913.rc2261878340@nixpkgs.nixlore.dev>
References: <431913@nixpkgs.nixlore.dev> <431913.rc2261878340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431913#discussion_r2261924453
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bork/package.nix b/pkgs/by-name/bo/bork/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  stdenv,
> +  zig_0_14,
> +}:
> +
> +let
> +  zig = zig_0_14;
> +in
> +stdenv.mkDerivation rec {

I ended up using finalAttrs because I plan to send some changes upstream, will ask for a release, and will reference finalAttrs in the changelog URL (if not also the src git tag)
