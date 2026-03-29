From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 11:23:04 +0000
Message-ID: <501366.rc3006051915@nixpkgs.nixlore.dev>
In-Reply-To: <501366.patch.26e9b1967982@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.patch.26e9b1967982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006051915
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    electron
> +    copyDesktopItems
> +  ];
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-Yrnh9634K770l9WxKS7CddkWds2fhULd3aGhsOBHBN8=";
> +    fetcherVersion = 1;

This also needs a hash update
```suggestion
    fetcherVersion = 3;
```
