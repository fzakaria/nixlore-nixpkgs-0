From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aristotle: init at 2.1.0
Date: Sun, 01 Mar 2026 02:28:04 +0000
Message-ID: <479492.rc2868235339@nixpkgs.nixlore.dev>
In-Reply-To: <479492.patch.527541eae0f1@nixpkgs.nixlore.dev>
References: <479492@nixpkgs.nixlore.dev> <479492.patch.527541eae0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479492#discussion_r2868235339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aristotlelib/default.nix b/pkgs/development/python-modules/aristotlelib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pydantic
> +    httpx
> +    textual
> +  ];
> +

```suggestion

  pythonImportsCheck = [ "aristotlelib" ]

```

if we have no tests we should at least do
