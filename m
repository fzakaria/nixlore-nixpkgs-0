From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stevia: init at 0.51.0
Date: Tue, 23 Dec 2025 20:02:45 +0000
Message-ID: <467590.rc2644157979@nixpkgs.nixlore.dev>
In-Reply-To: <467590.rc2616884845@nixpkgs.nixlore.dev>
References: <467590@nixpkgs.nixlore.dev> <467590.rc2616884845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467590#discussion_r2644157979
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    python3
> +    wayland-scanner
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    appstream
> +    cmake

@Aleksanaa just continuing from https://github.com/NixOS/nixpkgs/pull/466897 and didn't spot it.
