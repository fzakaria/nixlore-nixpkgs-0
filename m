From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stevia: init at 0.51.0
Date: Sun, 14 Dec 2025 09:54:27 +0000
Message-ID: <467590.rc2616885600@nixpkgs.nixlore.dev>
In-Reply-To: <467590.patch.d0945c121e7d@nixpkgs.nixlore.dev>
References: <467590@nixpkgs.nixlore.dev> <467590.patch.d0945c121e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467590#discussion_r2616885600
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    appstream
> +    cmake
> +    feedbackd
> +    fzf

`fzf` has no libraries. You may want to add it to wrapper `PATH`? Also for some other dependencies.
