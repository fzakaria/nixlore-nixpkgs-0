From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Sun, 04 Oct 2026 19:37:27 +0000
Message-ID: <569651.rc4179022101@nixpkgs.nixlore.dev>
In-Reply-To: <569651.rc4176311752@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev> <569651.rc4176311752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#discussion_r4179022101
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gammastep/package.nix b/pkgs/by-name/ga/gammastep/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  withGeoclue ? withGeolocation && stdenv.hostPlatform.isLinux,
> +  geoclue2,
> +  geoclue ? geoclue2,
> +  withAppIndicator ? stdenv.hostPlatform.isLinux,
> +  libayatana-appindicator,
> +}:
> +
> +stdenv.mkDerivation rec {

Done.
