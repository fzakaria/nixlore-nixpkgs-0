From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.asysocks: 0.2.17 -> 0.2.18, python313Packages.minikerberos: 0.4.7 -> 0.4.9, python313Packages.asyauth: 0.0.22 -> 0.0.23
Date: Wed, 31 Dec 2025 10:00:14 +0000
Message-ID: <475515.c3701874277@nixpkgs.nixlore.dev>
In-Reply-To: <475515@nixpkgs.nixlore.dev>
References: <475515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475515#issuecomment-3701874277
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475515`
Commit: `f9359185b982469e9c3da8456be49f144e89f7ee`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.aardwolf
- python314Packages.aardwolf.dist

  :white_check_mark: 62 packages built:

- autobloody
- autobloody.dist
- knowsmore
- knowsmore.dist
- netexec
- netexec.dist
- pygpoabuse
- pygpoabuse.dist
- python313Packages.aardwolf
- python313Packages.aardwolf.dist
- python313Packages.aiosmb
- python313Packages.aiosmb.dist
- python313Packages.asyauth
- python313Packages.asyauth.dist
- python313Packages.asysocks
- python313Packages.asysocks.dist
- python313Packages.badauth
- python313Packages.badauth.dist
- python313Packages.badldap
- python313Packages.badldap.dist
- python313Packages.bloodyad
- python313Packages.bloodyad.dist
- python313Packages.kerbad
- python313Packages.kerbad.dist
- python313Packages.lsassy
- python313Packages.lsassy.dist
- python313Packages.minikerberos
- python313Packages.minikerberos.dist
- python313Packages.msldap
- python313Packages.msldap.dist
- python313Packages.pypykatz
- python313Packages.pypykatz.dist
- python313Packages.unidns
- python313Packages.unidns.dist
- python313Packages.winsspi
- python313Packages.winsspi.dist
- python314Packages.aiosmb
- python314Packages.aiosmb.dist
- python314Packages.asyauth
- python314Packages.asyauth.dist
- python314Packages.asysocks
- python314Packages.asysocks.dist
- python314Packages.badauth
- python314Packages.badauth.dist
- python314Packages.badldap
- python314Packages.badldap.dist
- python314Packages.bloodyad
- python314Packages.bloodyad.dist
- python314Packages.kerbad
- python314Packages.kerbad.dist
- python314Packages.lsassy
- python314Packages.lsassy.dist
- python314Packages.minikerberos
- python314Packages.minikerberos.dist
- python314Packages.msldap
- python314Packages.msldap.dist
- python314Packages.pypykatz
- python314Packages.pypykatz.dist
- python314Packages.unidns
- python314Packages.unidns.dist
- python314Packages.winsspi
- python314Packages.winsspi.dist

---

Error logs: `x86_64-linux`

python314Packages.aardwolf
<pre>  cargo:rustc-check-cfg=cfg(Py_3_13)
  cargo:rerun-if-env-changed=PYO3_CROSS
  cargo:rerun-if-env-changed=PYO3_CROSS_LIB_DIR
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_VERSION
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_IMPLEMENTATION
  cargo:rerun-if-env-changed=PYO3_NO_PYTHON
  cargo:rerun-if-env-changed=_PYTHON_SYSCONFIGDATA_NAME
  cargo:rerun-if-env-changed=PYO3_ENVIRONMENT_SIGNATURE
  cargo:rerun-if-env-changed=PYO3_PYTHON
  cargo:rerun-if-env-changed=PYO3_PRINT_CONFIG
  cargo:rerun-if-env-changed=PYO3_USE_ABI3_FORWARD_COMPATIBILITY

  --- stderr
  error: the configured Python interpreter version (3.14) is newer than PyO3&#x27;s maximum supported version (3.13)
  = help: please check if an updated version of PyO3 is available. Current version: 0.23.5
  = help: set PYO3_USE_ABI3_FORWARD_COMPATIBILITY=1 to suppress this check and build anyway using the stable ABI
warning: build failed, waiting for other jobs to finish...
error: `cargo rustc --lib --message-format=json-render-diagnostics --manifest-path aardwolf/utils/rlers/Cargo.toml --target x86_64-unknown-linux-gnu --release -v --features pyo3/extension-module --crate-type cdylib --` failed with code 101

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
