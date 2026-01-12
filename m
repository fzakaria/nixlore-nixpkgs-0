From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.35.2+k0s.0
Date: Mon, 12 Jan 2026 15:26:58 +0000
Message-ID: <479140.rc2682764673@nixpkgs.nixlore.dev>
In-Reply-To: <479140.patch.1eef3b288da2@nixpkgs.nixlore.dev>
References: <479140@nixpkgs.nixlore.dev> <479140.patch.1eef3b288da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479140#discussion_r2682764673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k0/k0s/package.nix b/pkgs/by-name/k0/k0s/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  fetchurl,
> +  buildPackages,
> +  installShellFiles,
> +  testers,
> +}:
> +let
> +  inherit (stdenv.hostPlatform) system;
> +  throwSystem = throw "k0s has not been packaged for ${system} yet.";

```suggestion
  throwSystem = throw "k0s is not available for ${system}.";
```
