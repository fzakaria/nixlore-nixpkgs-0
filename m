From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.llama-cloud: 0.1.45 -> 1.6.0; upgrade dependents; drop deprecated packages
Date: Fri, 13 Mar 2026 22:29:52 +0000
Message-ID: <499644.rc2934047925@nixpkgs.nixlore.dev>
In-Reply-To: <499644.patch.771a2e4285d5@nixpkgs.nixlore.dev>
References: <499644@nixpkgs.nixlore.dev> <499644.patch.771a2e4285d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499644#discussion_r2934047925
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cloud/default.nix b/pkgs/development/python-modules/llama-cloud/default.nix
> @@ -3,30 +3,43 @@
> [...]
> +
> +  build-system = [ hatchling ];
>  
>    dependencies = [
>      httpx
>      pydantic
> +    hatchling
> +    hatch-fancy-pypi-readme

```suggestion
```

Both of these should be in `build-system` instead of `dependencies`, see the upstream `pyproject.toml`.
