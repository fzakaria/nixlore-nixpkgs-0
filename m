From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Wed, 05 Aug 2026 08:40:38 +0000
Message-ID: <471079.rc3719165210@nixpkgs.nixlore.dev>
In-Reply-To: <471079.patch.9ce48289ad16@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.patch.9ce48289ad16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r3719165210
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ark/wrapper.nix b/pkgs/by-name/ar/ark/wrapper.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    passthru = { inherit recommendedPackages; };
> +
> +    meta = ark.meta // {
> +      maintainers = with lib.maintainers; [ Th1nkK1D ];
> +      # To prevent builds on hydra

Why prevent building on Hydra?
