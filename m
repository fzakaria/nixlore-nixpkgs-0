From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 10:22:32 +0000
Message-ID: <575303.rc4306655446@nixpkgs.nixlore.dev>
In-Reply-To: <575303.patch.8404e15a2ed5@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev> <575303.patch.8404e15a2ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#discussion_r4306655446
X-GitHub-Login: K900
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

Also, does this mean the normal version also gets the kirigami-addons dep? It's probably not a big deal.
