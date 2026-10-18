From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 11:55:40 +0000
Message-ID: <575303.rc4306917873@nixpkgs.nixlore.dev>
In-Reply-To: <575303.patch.8404e15a2ed5@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev> <575303.patch.8404e15a2ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#discussion_r4306917873
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
> @@ -30,7 +35,24 @@ mkKdeDerivation {
> [...]
>      ebook_tools
>      discount
> +
> +    # Needed at runtime by the mobile UI
> +    kirigami-addons
>    ];
>  
> +  # Move the mobile (Kirigami) UI into a separate output, so it doesn't show up

Nit: can you drop this comment? It doesn't really seem necessary and feels very uhh LLM-y.
