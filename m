From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Sat, 11 Oct 2025 21:07:18 +0000
Message-ID: <444217.rc2423133220@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2423133220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,216 @@
> [...]
> +    withBlas = true; # Some functions used by Graphest require BLAS
> +  };
> +
> +  version = "1.3.3-unstable-2024-08-30"; # 1.3.3 build fails because Rust removed default_free_fn
> +  src = fetchFromGitHub {
> +    owner = "unageek";
> +    repo = "graphest";
> +    rev = "e9730220349a6da9816f930b5a37c2a75b74bf9c"; # tag = "v${version}";

```suggestion
    rev = "e9730220349a6da9816f930b5a37c2a75b74bf9c";
```
