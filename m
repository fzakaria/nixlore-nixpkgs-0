From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: make ibus dependency optional (opt-in)
Date: Mon, 26 Jan 2026 14:20:35 +0000
Message-ID: <483843.rc2727797385@nixpkgs.nixlore.dev>
In-Reply-To: <483843.patch.2549b02fff44@nixpkgs.nixlore.dev>
References: <483843@nixpkgs.nixlore.dev> <483843.patch.2549b02fff44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843#discussion_r2727797385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
> @@ -89,20 +101,46 @@ buildBazelPackage rec {
> [...]
> +      direct \
> +      hiragana \
> +      katakana_full \
> +      katakana_half \
> +      properties \
> +      tool
> +    do
> +      ln -s "../icons/mozc/$icon_name.png" "$out/share/ibus-mozc/$icon_name.png"

Can we maybe copy all pngs in that directory?
