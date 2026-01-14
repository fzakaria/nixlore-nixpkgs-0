From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Wed, 14 Jan 2026 22:17:15 +0000
Message-ID: <475728.rc2692260951@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2690105806@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2690105806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2692260951
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    homepage = "https://github.com/korcankaraokcu/PINCE";
> +    mainProgram = "pince";
> +    license = with licenses; [
> +      gpl3Plus
> +      cc-by-30
> +    ];
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ yuannan ];

It makes it more explicit where values are coming from. It's generally better to put the `with` statement as close as possible to the usage site and have its scope be as small as possible.
In the case of `meta`, both styles are acceptable in general. If you have a preference, keep it: it's your package to maintain. If you don't care, I'd say follow the suggestion.
