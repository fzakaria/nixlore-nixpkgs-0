From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wordfreq: 3.0.2 -> 3.2.0
Date: Mon, 20 Jul 2026 02:08:47 +0000
Message-ID: <542527.rc3611730892@nixpkgs.nixlore.dev>
In-Reply-To: <542527.patch.c38cd58039ff@nixpkgs.nixlore.dev>
References: <542527@nixpkgs.nixlore.dev> <542527.patch.c38cd58039ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542527#discussion_r3611730892
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locate/default.nix b/pkgs/development/python-modules/locate/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "locate" ];
> +
> +  meta = {
> +    description = "Locate files relative to the current Python script";
> +    homepage = "https://github.com/AutoActuary/locate";
> +    changelog = "https://github.com/AutoActuary/locate/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/AutoActuary/locate/releases/tag/${finalAttrs.src.tag}";
```
