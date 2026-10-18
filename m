From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 11:55:24 +0000
Message-ID: <575303.rc4306917086@nixpkgs.nixlore.dev>
In-Reply-To: <575303.rc4306655446@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev> <575303.rc4306655446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#discussion_r4306917086
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
> @@ -30,7 +40,20 @@ mkKdeDerivation {
>      djvulibre
>      ebook_tools
>      discount
> +
> +    # Needed at runtime by the mobile UI
> +    kirigami-addons

(I just realized I forgot to remove it from `extraBuildInputs` before, that's what happens when you do changes by hand in our time :) )
