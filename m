From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 11:47:09 +0000
Message-ID: <501366.rc3006084365@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3006051915@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3006051915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006084365
X-GitHub-Login: lnk3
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

Yep, I'm on it I notice the same this morning. I'm trying pnpm_10 directly. 

Do I need to update fetcher version to 3? I read the [manual](https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm-fetcherVersion) but I don't find it very clear.
