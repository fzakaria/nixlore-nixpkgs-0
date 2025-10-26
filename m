From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 02:33:26 +0000
Message-ID: <453792.rc2463163784@nixpkgs.nixlore.dev>
In-Reply-To: <453792.patch.1e34678aa1b3@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.patch.1e34678aa1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2463163784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doublemetaphone/default.nix b/pkgs/development/python-modules/doublemetaphone/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-VPJqHxQHLiLSko+aJYTIgISluHPARgQN5pYWYxP9QKQ=";
> +  };
> +
> +  build-system = [
> +    cython
> +    setuptools
> +    wheel

```suggestion
```
