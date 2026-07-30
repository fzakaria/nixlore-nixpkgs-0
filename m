From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octodns-providers.porkbun: init at 0.1.0
Date: Thu, 30 Jul 2026 22:51:36 +0000
Message-ID: <517510.rc3686795429@nixpkgs.nixlore.dev>
In-Reply-To: <517510.patch.0e6e424ddf4d@nixpkgs.nixlore.dev>
References: <517510@nixpkgs.nixlore.dev> <517510.patch.0e6e424ddf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517510#discussion_r3686795429
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oinker/default.nix b/pkgs/development/python-modules/oinker/default.nix

```suggestion
  optional-dependencies = {
    cli = [
      rich
      typer
    ];
  };

  nativeCheckInputs = [
    pytestCheckHook
    pytest-cov-stub
    pytest-asyncio
  ]
  ++ finalAttrs.finalPackage.optional-dependencies.cli;
```

We can tests here too
