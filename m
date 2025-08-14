From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arashi: init at unstable-2025-08-14
Date: Thu, 14 Aug 2025 19:09:06 +0000
Message-ID: <433675.rc2277505090@nixpkgs.nixlore.dev>
In-Reply-To: <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
References: <433675@nixpkgs.nixlore.dev> <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433675#discussion_r2277505090
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/arashi-icon-theme/default.nix b/pkgs/data/icons/arashi-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Arashi icon theme";
> +    homepage = "https://github.com/0hStormy/Arashi";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ ritascarlet ];

Before you can add yourself as a maintainer of a package, you will need to add yourself to the maintainers list. See https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-become-a-maintainer
