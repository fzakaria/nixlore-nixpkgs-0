From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-desktop: init at unstable-2025-08-15
Date: Sat, 16 Aug 2025 13:55:25 +0000
Message-ID: <434069.rc2280441577@nixpkgs.nixlore.dev>
In-Reply-To: <434069.patch.eddddd63c9da@nixpkgs.nixlore.dev>
References: <434069@nixpkgs.nixlore.dev> <434069.patch.eddddd63c9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434069#discussion_r2280441577
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    description = "Radicle desktop app";
> +    homepage = "https://radicle.xyz";
> +    mainProgram = "radicle-desktop";
> +    license = with lib.licenses; [ gpl3 ];
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [
> +      matthiasbeyer
> +    ];

```suggestion
    maintainers = with lib.maintainers; [ matthiasbeyer ];
```
