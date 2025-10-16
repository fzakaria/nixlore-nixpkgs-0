From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tocaia: init at 0.9.0
Date: Thu, 16 Oct 2025 12:27:58 +0000
Message-ID: <452481.rc2435727668@nixpkgs.nixlore.dev>
In-Reply-To: <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
References: <452481@nixpkgs.nixlore.dev> <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452481#discussion_r2435727668
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocaia/package.nix b/pkgs/by-name/to/tocaia/package.nix
> @@ -1,32 +1,27 @@
> [...]
> -    license = licenses.bsd2;
> +    changelog = "https://github.com/manipuladordedados/tocaia/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ manipuladordedados ];
> +    platforms = lib.platforms.unix;
>      maintainers = with maintainers; [ manipuladordedados ];
>      platforms = platforms.unix;
>    };

Missing closing parenthesis here.
