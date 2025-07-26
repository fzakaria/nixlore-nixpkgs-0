From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Sat, 26 Jul 2025 20:00:43 +0000
Message-ID: <426830.rc2233240139@nixpkgs.nixlore.dev>
In-Reply-To: <426830.rc2232924249@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.rc2232924249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2233240139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    python3Packages.soupsieve
> +    python3Packages.typing-extensions
> +    python3Packages.webencodings
> +    groff
> +  ];
> +
> +  # cppman pins all dependency versions via requirements.txt as install_requires, causing this check to fail.
> +  dontCheckRuntimeDeps = true;

You can just patch it in postPatch to beatifullsoup4
