From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aionanoleaf2: init at 1.0.2
Date: Mon, 30 Mar 2026 01:48:55 +0000
Message-ID: <502419.rc3007152089@nixpkgs.nixlore.dev>
In-Reply-To: <502419.patch.f18f9892d1aa@nixpkgs.nixlore.dev>
References: <502419@nixpkgs.nixlore.dev> <502419.patch.f18f9892d1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502419#discussion_r3007152089
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aionanoleaf2/default.nix b/pkgs/development/python-modules/aionanoleaf2/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "aionanoleaf2" ];
> +
> +  meta = {
> +    description = "Async Python package for the Nanoleaf API";
> +    homepage = "https://github.com/loebi-ch/aionanoleaf2";
> +    changelog = "https://github.com/loebi-ch/aionanoleaf2/releases/tag/v${finalAttrs.version}";

I have a strong preference for
```suggestion
    changelog = "https://github.com/loebi-ch/aionanoleaf2/releases/tag/${finalAttrs.src.tag}";
```
but I know some people disagree.
