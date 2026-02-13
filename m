From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noogle-search: init at 0.2.0
Date: Fri, 13 Feb 2026 06:41:38 +0000
Message-ID: <487263.rc2802564739@nixpkgs.nixlore.dev>
In-Reply-To: <487263.patch.57201334cbd8@nixpkgs.nixlore.dev>
References: <487263@nixpkgs.nixlore.dev> <487263.patch.57201334cbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487263#discussion_r2802564739
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noogle-search/package.nix b/pkgs/by-name/no/noogle-search/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +        lib.makeBinPath [
> +          bat
> +          fzf
> +          xdg-utils
> +        ]
> +      }
> +  '';
> +

you can add a `passthru.updateScript` which the @r-ryantm bot will use to open auto update prs, but it is optional if you want to keep it up-to-date yourself.
