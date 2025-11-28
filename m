From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kani: init at 0.67.0
Date: Fri, 28 Nov 2025 22:55:03 +0000
Message-ID: <465718.rc2572634293@nixpkgs.nixlore.dev>
In-Reply-To: <465718.patch.c329ef2ad665@nixpkgs.nixlore.dev>
References: <465718@nixpkgs.nixlore.dev> <465718.patch.c329ef2ad665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465718#discussion_r2572634293
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kani/package.nix b/pkgs/by-name/ka/kani/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    homepage = "https://github.com/model-checking/kani";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ sandarukasa ];
> +    changelog = "${homepage}/releases/tag/${pname}-${version}";
> +    platforms = lib.platforms.linux;

```suggestion
```

Upstream also provides darwin releases, so I think it should be fine to keep the `buildRustPackage` default of `lib.platforms.all`. `mainProgram` should also be set.
