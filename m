From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefect-redis: init at 0.2.11
Date: Mon, 21 Sep 2026 20:27:49 +0000
Message-ID: <558058.rc4066137624@nixpkgs.nixlore.dev>
In-Reply-To: <558058.patch.718c21ac01c4@nixpkgs.nixlore.dev>
References: <558058@nixpkgs.nixlore.dev> <558058.patch.718c21ac01c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558058#discussion_r4066137624
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect-redis/default.nix b/pkgs/development/python-modules/prefect-redis/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  setuptools-scm,
> +  prefect,
> +  redis,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "prefect-redis";
> +  version = "0.2.11";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
