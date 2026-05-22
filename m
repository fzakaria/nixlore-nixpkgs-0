From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] critiq: init at 1.12.6
Date: Fri, 22 May 2026 23:17:47 +0000
Message-ID: <501812.rc3291594611@nixpkgs.nixlore.dev>
In-Reply-To: <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
References: <501812@nixpkgs.nixlore.dev> <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501812#discussion_r3291594611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/critiq/package.nix b/pkgs/by-name/cr/critiq/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    libsecret
> +    musl
> +    nss
> +  ];
> +
> +  sourceRoot = lib.optionalString stdenvNoCC.hostPlatform.isDarwin "Critiq.app";
> +
> +  buildPhase = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''

```suggestion
  unpackPhase = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
```
