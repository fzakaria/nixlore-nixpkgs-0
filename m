From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 10:57:35 +0000
Message-ID: <434081.rc2280369315@nixpkgs.nixlore.dev>
In-Reply-To: <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev> <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#discussion_r2280369315
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      mit
> +      # or
> +      asl20
> +    ];
> +    platforms = pkgs.lib.platforms.unix;
> +    maintainers = with pkgs.lib.maintainers; [
> +      matthiasbeyer
> +    ];

```suggestion
    license = with lib.licenses; [
      asl20 # or
      mit
    ];
    maintainers = with lib.maintainers; [ matthiasbeyer ];
```

Cleanup
platform should already be handled by `buildRustPackage`
