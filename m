From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidhash: init at 3
Date: Mon, 25 May 2026 19:35:58 +0000
Message-ID: <524005.rc3299699067@nixpkgs.nixlore.dev>
In-Reply-To: <524005.patch.e20457e76aa4@nixpkgs.nixlore.dev>
References: <524005@nixpkgs.nixlore.dev> <524005.patch.e20457e76aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524005#discussion_r3299699067
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidhash/package.nix b/pkgs/by-name/ra/rapidhash/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  lib,
> +  ...

```suggestion
```

always unnecessary due to `callPackage`'s argument inspection
