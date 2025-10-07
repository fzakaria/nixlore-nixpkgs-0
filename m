From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.qiskit: 2.1.1 -> 2.2.1
Date: Tue, 07 Oct 2025 06:24:48 +0000
Message-ID: <449244.rc2409521591@nixpkgs.nixlore.dev>
In-Reply-To: <449244.patch.d21f2f2d6831@nixpkgs.nixlore.dev>
References: <449244@nixpkgs.nixlore.dev> <449244.patch.d21f2f2d6831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449244#discussion_r2409521591
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -3,77 +3,136 @@
> [...]
> +    setuptools-rust
> +    wheel
> +  ];
> +
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook
> +    cargo
> +    rustc

already propagated by the hook above
```suggestion

```
