From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.meta-memcache: init at 2.0.2
Date: Sun, 19 Oct 2025 03:14:02 +0000
Message-ID: <453090.rc2442735864@nixpkgs.nixlore.dev>
In-Reply-To: <453090.patch.4e8718ce21d8@nixpkgs.nixlore.dev>
References: <453090@nixpkgs.nixlore.dev> <453090.patch.4e8718ce21d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453090#discussion_r2442735864
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meta-memcache/default.nix b/pkgs/development/python-modules/meta-memcache/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "meta-memcache";
> +  version = "2.0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "RevenueCat";
> +    repo = "meta-memcache-py";
> +    tag = "v2.0.2";

```suggestion
    tag = "v${version}";
```
