From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 22:32:04 +0000
Message-ID: <453976.rc2446276556@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.4fe56dbdfca4@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.4fe56dbdfca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446276556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pluralizer/default.nix b/pkgs/development/python-modules/pluralizer/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "pluralizer" ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
```
