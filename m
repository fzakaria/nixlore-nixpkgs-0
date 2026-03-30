From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Mon, 30 Mar 2026 03:14:23 +0000
Message-ID: <504804.rc3007303512@nixpkgs.nixlore.dev>
In-Reply-To: <504804.patch.914a01ab1278@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.patch.914a01ab1278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3007303512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natto-py/default.nix b/pkgs/development/python-modules/natto-py/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-G7IYv5MNVfsTcTKQIMRAP9apTrMUo9+JnM3OWcV35X8=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = lib.optionals includeMecab [ mecab ];

```suggestion
```
Use a patch to hardcode the path to the macab executable instead.
