From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-sweep: init at 0.8.0
Date: Wed, 24 Dec 2025 08:25:21 +0000
Message-ID: <472014.rc2645118021@nixpkgs.nixlore.dev>
In-Reply-To: <472014.patch.6b906cc026c0@nixpkgs.nixlore.dev>
References: <472014@nixpkgs.nixlore.dev> <472014.patch.6b906cc026c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472014#discussion_r2645118021
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-sweep/package.nix b/pkgs/by-name/ni/nix-sweep/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    homepage = "https://github.com/jzbor/nix-sweep";
> +    changelog = "https://github.com/jzbor/nix-sweep/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "nix-sweep";
> +    maintainers = with lib.maintainers; [
> +      jzbor
> +    ];
> +    platforms = lib.platforms.all;

```suggestion
```

`buildRustPackage` sets available platforms.
