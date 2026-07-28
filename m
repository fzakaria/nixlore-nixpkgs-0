From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.iterm2: 2.13 -> 2.20, clean up
Date: Tue, 28 Jul 2026 00:24:26 +0000
Message-ID: <546474.rc3661859271@nixpkgs.nixlore.dev>
In-Reply-To: <546474.patch.6c73d88ff3fd@nixpkgs.nixlore.dev>
References: <546474@nixpkgs.nixlore.dev> <546474.patch.6c73d88ff3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546474#discussion_r3661859271
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iterm2/default.nix b/pkgs/development/python-modules/iterm2/default.nix
> @@ -3,30 +3,29 @@
>    buildPythonPackage,
>    fetchPypi,
>    protobuf,
> +  setuptools,

Please apply

```suggestion
  pytest-asyncio,
  pytestCheckHook,
  setuptools,
```

(and then add to nativeCheckInputs)
