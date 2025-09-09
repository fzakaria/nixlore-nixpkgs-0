From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.kantoku: init at 0.18.3, python313Packages.bentoml: 1.4.19 -> 1.4.23
Date: Tue, 09 Sep 2025 21:49:12 +0000
Message-ID: <441568.rc2334895865@nixpkgs.nixlore.dev>
In-Reply-To: <441568.patch.bd56cefe0df1@nixpkgs.nixlore.dev>
References: <441568@nixpkgs.nixlore.dev> <441568.patch.bd56cefe0df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441568#discussion_r2334895865
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kantoku/default.nix b/pkgs/development/python-modules/kantoku/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [
> +    gevent
> +    mock
> +    pytest-cov-stub
> +    pytestCheckHook
> +    pyyaml
> +  ];
> +

```suggestion
    pyyaml
  ];

  nativeCheckInputs = [ pytestCheckHook ];
```

Please use the test runner with the `nativeCheckInputs` attribute.
