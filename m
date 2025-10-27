From: "galabovaa" <galabovaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update highs to 1.12.0
Date: Mon, 27 Oct 2025 12:39:56 +0000
Message-ID: <456159.rc2465501633@nixpkgs.nixlore.dev>
In-Reply-To: <456159.rc2465296428@nixpkgs.nixlore.dev>
References: <456159@nixpkgs.nixlore.dev> <456159.rc2465296428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456159#discussion_r2465501633
X-GitHub-Login: galabovaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highs/package.nix b/pkgs/by-name/hi/highs/package.nix
> @@ -48,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.mit;
>      platforms = platforms.all;
>      mainProgram = "highs";
> -    maintainers = with maintainers; [ silky ];
> +    maintainers = with maintainers; [ galabovaa silky ];

Thank you! was not sure how to do that here so I opened a new PR
