From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interval-tree: init at 3.1.1
Date: Fri, 19 Jun 2026 17:56:40 +0000
Message-ID: <533356.rc3443965974@nixpkgs.nixlore.dev>
In-Reply-To: <533356.patch.faf8db43abfd@nixpkgs.nixlore.dev>
References: <533356@nixpkgs.nixlore.dev> <533356.patch.faf8db43abfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533356#discussion_r3443965974
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interval-tree/package.nix b/pkgs/by-name/in/interval-tree/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp -r $src/include/ $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

```suggestion

passthru.updateScript = nix-update-script { };

```

why not, lets r-ryantm bot update your package so you can auto merge with merge bot, worth testing properly but for simple github it should work
