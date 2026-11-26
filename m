From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fireperf: init at 0.4.0
Date: Thu, 26 Nov 2026 01:35:52 +0000
Message-ID: <593361.rc4702920436@nixpkgs.nixlore.dev>
In-Reply-To: <593361.rc4702525675@nixpkgs.nixlore.dev>
References: <593361@nixpkgs.nixlore.dev> <593361.rc4702525675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593361#discussion_r4702920436
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireperf/package.nix b/pkgs/by-name/fi/fireperf/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  libxslt,
> +  autoreconfHook,
> +  docbook-xsl-ns,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fireperf";
> +  version = "0.3.0";
> +

Thanks! updated.
