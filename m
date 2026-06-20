From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16, add dependency
Date: Sat, 20 Jun 2026 00:44:37 +0000
Message-ID: <507572.rc3445082746@nixpkgs.nixlore.dev>
In-Reply-To: <507572.patch.d991fa47d2dc@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev> <507572.patch.d991fa47d2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572#discussion_r3445082746
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-revealtype-injector/default.nix b/pkgs/development/python-modules/pytest-revealtype-injector/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pytest_revealtype_injector" ];
> +
> +  meta = {
> +    description = "Pytest plugin for replacing reveal_type calls with static and runtime checks";
> +    homepage = "https://github.com/abelcheung/pytest-revealtype-injector";
> +    changelog = "https://github.com/abelcheung/pytest-revealtype-injector/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/abelcheung/pytest-revealtype-injector/releases/tag/${finalAttrs.src.tag}";
```
