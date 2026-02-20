From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rosbags: add missing safelz4 dependency on python >=3.14
Date: Fri, 20 Feb 2026 05:51:58 +0000
Message-ID: <477020.rc2831507945@nixpkgs.nixlore.dev>
In-Reply-To: <477020.patch.1c2fa842627b@nixpkgs.nixlore.dev>
References: <477020@nixpkgs.nixlore.dev> <477020.patch.1c2fa842627b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477020#discussion_r2831507945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safelz4/default.nix b/pkgs/development/python-modules/safelz4/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    hypothesis
> +    pytestCheckHook
> +    pytest-benchmark
> +    setuptools-rust
> +    xxhash

```suggestion
    pytestCheckHook
    xxhash
```
those are not truly needed
