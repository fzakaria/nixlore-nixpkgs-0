From: "bingbongboink" <bingbongboink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onscripter-en: reinit at 2025-06-08
Date: Mon, 27 Oct 2025 17:41:21 +0000
Message-ID: <456025.rc2466536576@nixpkgs.nixlore.dev>
In-Reply-To: <456025.rc2466291688@nixpkgs.nixlore.dev>
References: <456025@nixpkgs.nixlore.dev> <456025.rc2466291688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456025#discussion_r2466536576
X-GitHub-Login: bingbongboink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter-en/package.nix b/pkgs/by-name/on/onscripter-en/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  strictDeps = true;
> +
> +  meta = {
> +    homepage = "https://github.com/Galladite27/ONScripter-EN";
> +    description = "Visual novel scripting engine, with support for English and Japanese.";
> +    license = lib.licenses.gpl2;

Changed to "license = lib.licenses.gpl2Plus"
