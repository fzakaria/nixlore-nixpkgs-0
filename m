From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpgme2: init at 2.0.1; gpgmepp, gpgmepy: init at 2.0.0
Date: Sun, 14 Sep 2025 12:35:12 +0000
Message-ID: <434821.rc2347302880@nixpkgs.nixlore.dev>
In-Reply-To: <434821.patch.cde79953981e@nixpkgs.nixlore.dev>
References: <434821@nixpkgs.nixlore.dev> <434821.patch.cde79953981e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434821#discussion_r2347302880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpgme2/package.nix b/pkgs/by-name/gp/gpgme2/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      management.
> +    '';
> +    license = with lib.licenses; [
> +      lgpl21Plus
> +      gpl3Plus
> +    ];
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ dotlambda ];

Please do not add packages for other maintainers without them knowing about that
