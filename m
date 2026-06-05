From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spsdk: 3.6.0 -> 3.9.0
Date: Fri, 05 Jun 2026 22:00:52 +0000
Message-ID: <528570.rc3365617028@nixpkgs.nixlore.dev>
In-Reply-To: <528570.patch.0fc34fd699b9@nixpkgs.nixlore.dev>
References: <528570@nixpkgs.nixlore.dev> <528570.patch.0fc34fd699b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528570#discussion_r3365617028
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -48,23 +49,24 @@
> [...]
> -      --replace-fail "setuptools>=72.1,<74" "setuptools" \
> -      --replace-fail "setuptools_scm<8.2" "setuptools_scm"
> -  '';
> +  # postPatch = ''
> +  #   substituteInPlace pyproject.toml \
> +  #     --replace-fail "setuptools>=72.1,<74" "setuptools" \
> +  #     --replace-fail "setuptools_scm<8.2" "setuptools_scm"
> +  # '';

```suggestion
```
