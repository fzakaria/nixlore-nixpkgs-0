From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hepdata-lib: init at 0.21.0
Date: Sun, 19 Jul 2026 22:51:38 +0000
Message-ID: <543620.rc3611503871@nixpkgs.nixlore.dev>
In-Reply-To: <543620.patch.36a552c0c831@nixpkgs.nixlore.dev>
References: <543620@nixpkgs.nixlore.dev> <543620.patch.36a552c0c831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543620#discussion_r3611503871
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hepdata-lib/default.nix b/pkgs/development/python-modules/hepdata-lib/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  disabledTestPaths = [ "tests/test_notebooks.py" ];
> +
> +  pythonImportsCheck = [ "hepdata_lib" ];
> +
> +  meta = {
> +    description = "Library for getting your data into HEPData";
> +    homepage = "https://github.com/HEPData/hepdata_lib";
> +    changelog = "https://github.com/HEPData/hepdata_lib/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/HEPData/hepdata_lib/releases/tag/v${finalAttrs.version}";
```
