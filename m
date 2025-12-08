From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: 2.1.3 -> 2.1.4, additional desktop entries
Date: Mon, 08 Dec 2025 19:33:51 +0000
Message-ID: <467641.rc2599871844@nixpkgs.nixlore.dev>
In-Reply-To: <467641.rc2599042427@nixpkgs.nixlore.dev>
References: <467641@nixpkgs.nixlore.dev> <467641.rc2599042427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467641#discussion_r2599871844
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunvox/package.nix b/pkgs/by-name/su/sunvox/package.nix
> @@ -68,21 +68,58 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        icon = "sunvox";
> +        categories = [
> +          "AudioVideo"
> +          "Audio"
> +          "Midi"
> +        ];
> +      })
> +    ];

Yeah, I should have done this from the get go. Thank you!
