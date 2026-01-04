From: "spjoes" <spjoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] We10XOS-cursors: init at 0-unstable-2026-01-02
Date: Sun, 04 Jan 2026 00:33:06 +0000
Message-ID: <476444.rc2659232800@nixpkgs.nixlore.dev>
In-Reply-To: <476444.rc2659196004@nixpkgs.nixlore.dev>
References: <476444@nixpkgs.nixlore.dev> <476444.rc2659196004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476444#discussion_r2659232800
X-GitHub-Login: spjoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/we10xos-cursors/package.nix b/pkgs/by-name/we/we10xos-cursors/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "We10XOS cursors for linux desktops";
> +    homepage = "https://github.com/yeyushengfan258/We10XOS-cursors";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ ];

I added myself to maintainer-list.nix, completely forgot to add myself in the package.nix.
Fixed in commit https://github.com/NixOS/nixpkgs/pull/476444/commits/10bb35752086029cf7dcf441e611707272707984
