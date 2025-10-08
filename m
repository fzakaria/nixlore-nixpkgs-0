From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Wed, 08 Oct 2025 09:15:30 +0000
Message-ID: <427863.rc2413173801@nixpkgs.nixlore.dev>
In-Reply-To: <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2413173801
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    xmake build --yes -j $NIX_BUILD_CORES -vD goldfish
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # workaround for xmake cannot use system deps

So it's fine for non-windows platforms?
