From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyoprf: init at 0.7.1
Date: Tue, 12 Aug 2025 01:55:25 +0000
Message-ID: <432855.rc2268389672@nixpkgs.nixlore.dev>
In-Reply-To: <432855.rc2268089108@nixpkgs.nixlore.dev>
References: <432855@nixpkgs.nixlore.dev> <432855.rc2268089108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432855#discussion_r2268389672
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboprf/package.nix b/pkgs/by-name/li/liboprf/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ pkgconf ];
> +
> +  buildInputs = [ libsodium ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

Doesn't work. `"$out"` is perfectly common and functional anyways
