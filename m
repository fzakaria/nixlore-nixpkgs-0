From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.neo4j-rust-ext: init at 6.3.1.0
Date: Mon, 21 Sep 2026 20:33:15 +0000
Message-ID: <558067.rc4066179825@nixpkgs.nixlore.dev>
In-Reply-To: <558067.patch.ba69d2ff0540@nixpkgs.nixlore.dev>
References: <558067@nixpkgs.nixlore.dev> <558067.patch.ba69d2ff0540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558067#discussion_r4066179825
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neo4j-rust-ext/default.nix b/pkgs/development/python-modules/neo4j-rust-ext/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  pytestCheckHook,
> +  pytest-mock,
> +  pytest-benchmark,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "neo4j-rust-ext";
> +  version = "6.3.0.0";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
