From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Mon, 16 Nov 2026 15:23:37 +0000
Message-ID: <578265.c6920658461@nixpkgs.nixlore.dev>
In-Reply-To: <578265@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#issuecomment-6920658461
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578265`
Commit: `d7d358e1fdac897c0582e6057db0aa8a4882cf59`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- atopile
- python314Packages.atopile
- python313Packages.atopile

  ✅ 22 packages built:

- aider-chat
- aider-chat-with-bedrock
- python314Packages.ploomber-core
- python314Packages.posthog
- aider-chat-with-playwright
- tftui
- aider-chat-with-browser
- gnome-frog
- python314Packages.jupysql-plugin
- python314Packages.jupysql
- vectorcode
- aider-chat-full
- aider-chat-with-help
- python313Packages.posthog
- python313Packages.ploomber-core
- python313Packages.jupysql-plugin
- python313Packages.jupysql
- vimPlugins.vectorcode-nvim
- lasuite-meet
- lasuite-drive
- adscan
- lasuite-docs

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- atopile
- python314Packages.atopile
- python313Packages.atopile

  ✅ 20 packages built:

- gnome-frog
- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat
- python314Packages.posthog
- tftui
- python314Packages.ploomber-core
- adscan
- lasuite-meet
- python313Packages.posthog
- python313Packages.ploomber-core
- lasuite-drive
- python314Packages.jupysql
- lasuite-docs
- python314Packages.jupysql-plugin
- python313Packages.jupysql-plugin
- aider-chat-with-browser
- python313Packages.jupysql
- aider-chat-full
- aider-chat-with-help

---
### `aarch64-darwin`

  ✅ 17 packages built:

- vectorcode
- python314Packages.posthog
- python314Packages.ploomber-core
- python314Packages.jupysql-plugin
- tftui
- vimPlugins.vectorcode-nvim
- python313Packages.posthog
- python313Packages.ploomber-core
- python313Packages.jupysql-plugin
- python314Packages.jupysql
- python313Packages.jupysql
- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat-with-browser
- aider-chat-full
- aider-chat-with-help

---

atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/gyqvpvwvh3nv7a8i9yw96qfd563bxfw8-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/gyqvpvwvh3nv7a8i9yw96qfd563bxfw8-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gyqvpvwvh3nv7a8i9yw96qfd563bxfw8-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/jj6hf5nnb08a295zs892dayklspiy0ay-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/jj6hf5nnb08a295zs892dayklspiy0ay-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jj6hf5nnb08a295zs892dayklspiy0ay-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/bff3hcz21xmvmrm8f26yjpmzpvwg81xc-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/bff3hcz21xmvmrm8f26yjpmzpvwg81xc-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/bff3hcz21xmvmrm8f26yjpmzpvwg81xc-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/85515cv7948w01yabnyfdcp568v9grvv-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/85515cv7948w01yabnyfdcp568v9grvv-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/85515cv7948w01yabnyfdcp568v9grvv-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
