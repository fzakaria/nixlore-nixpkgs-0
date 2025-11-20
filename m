From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlogue: init at 0.3.0
Date: Thu, 20 Nov 2025 14:14:33 +0000
Message-ID: <463356.rc2546230510@nixpkgs.nixlore.dev>
In-Reply-To: <463356.patch.3d7eae5f0f5e@nixpkgs.nixlore.dev>
References: <463356@nixpkgs.nixlore.dev> <463356.patch.3d7eae5f0f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463356#discussion_r2546230510
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlogue/package.nix b/pkgs/by-name/gi/gitlogue/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription = ''
> +      A cinematic Git commit replay tool for the terminal, turning your Git history into a living, animated story.
> +    '';
> +    homepage = "https://github.com/unhappychoice/gitlogue";
> +    changelog = "https://github.com/unhappychoice/gitlogue/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ chillcicada ];
> +    platforms = lib.platforms.all;

```suggestion
```

`buildRustPackage` sets available platforms
