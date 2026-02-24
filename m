From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inscriptis: fix build-system
Date: Tue, 24 Feb 2026 23:05:25 +0000
Message-ID: <493722.rc2849969370@nixpkgs.nixlore.dev>
In-Reply-To: <493722.patch.45795ef3cf40@nixpkgs.nixlore.dev>
References: <493722@nixpkgs.nixlore.dev> <493722.patch.45795ef3cf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493722#discussion_r2849969370
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inscriptis/default.nix b/pkgs/development/python-modules/inscriptis/default.nix
> @@ -2,11 +2,12 @@
> [...]
>    fetchFromGitHub,
> -  poetry-core,
> +  hatchling,
>    lxml,
>    fastapi,
>    httpx,
>    pytestCheckHook,
> +  pytest-cov,

```suggestion
  pytest-cov-stub,
```
