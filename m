From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.deeptutor: init at 1.4.2
Date: Tue, 30 Jun 2026 07:59:18 +0000
Message-ID: <535249.rc3497096012@nixpkgs.nixlore.dev>
In-Reply-To: <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev> <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249#discussion_r3497096012
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeptutor/default.nix b/pkgs/development/python-modules/deeptutor/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-asyncio
> +    git
> +  ]
> +  ++ optional-dependencies.partners;

```suggestion
  ++ finalAttrs.passthru.optional-dependencies.partners;
```
