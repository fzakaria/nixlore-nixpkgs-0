From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Sat, 14 Nov 2026 11:34:13 +0000
Message-ID: <578265.c6876657389@nixpkgs.nixlore.dev>
In-Reply-To: <578265@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#issuecomment-6876657389
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578265`
Commit: `dd79cc8593979826e7fee3ed755fdcfa30b3a737`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- atopile
- python314Packages.atopile
- python313Packages.atopile

  ✅ 22 packages built:

- adscan
- aider-chat-with-playwright
- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- lasuite-drive
- gnome-frog
- lasuite-docs
- aider-chat-with-help
- aider-chat-full
- lasuite-meet
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.ploomber-core
- python314Packages.posthog
- tftui
- python313Packages.posthog
- python313Packages.ploomber-core
- python313Packages.jupysql-plugin
- python313Packages.jupysql
- vectorcode
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  ❌ 5 packages failed to build:

- atopile
- aider-chat-full
- aider-chat-with-help
- python314Packages.atopile
- python313Packages.atopile

  ✅ 18 packages built:

- adscan
- aider-chat-with-playwright
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat
- gnome-frog
- lasuite-docs
- lasuite-drive
- lasuite-meet
- python313Packages.posthog
- python313Packages.ploomber-core
- python313Packages.jupysql-plugin
- python314Packages.posthog
- tftui
- python314Packages.ploomber-core
- python313Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.jupysql

---
### `aarch64-darwin`

  ✅ 17 packages built:

- aider-chat-with-bedrock
- aider-chat
- aider-chat-with-playwright
- aider-chat-with-browser
- python313Packages.posthog
- python313Packages.ploomber-core
- python313Packages.jupysql-plugin
- python314Packages.ploomber-core
- python314Packages.posthog
- tftui
- python313Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.jupysql
- aider-chat-full
- aider-chat-with-help
- vectorcode
- vimPlugins.vectorcode-nvim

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
<pre>copying path &#x27;/nix/store/7pqd8zbpqv9bzc5f9kikzpl50nlg3hr1-python3.13-python-slugify-8.0.4&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/cg9ig4vamwwmnsc617zqvsa3v0y5v4jh-python3.13-pytest-benchmark-5.3.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/mjdmsqfcg54j73p6laavchqaamvbpbff-python3.13-hypothesis-6.168.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/zj0kjx7wxhy5bgdg3hjnrhpdjbjwjz9x-python3.13-pint-0.25.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/l0bclj11r0a4mxhhs8z0vxaz2gh03i5n-python3.13-jsonschema-specifications-2025.9.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ibswhv766qhdx3529irp76sa5vvkliv7-python3.13-dataclasses-json-0.6.7&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hr3ywr4j1k9xscs169i7w78bk702dxhm-python3.13-hatch-vcs-0.5.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9zhgnmav6a4wa0n3xhjva8d9i1hrr56h-python3.13-cryptography-50.0.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/d2v0vz7ds6i3scn7j2ma32w1hd4xbsly-python3.13-pycares-5.0.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hzffr8kmb74diqnb2pasifn77qfa96x6-python3.13-black-26.5.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/fvkr7fk0s1rms66ak1b4r0sy06r9js1x-python3.13-trio-0.34.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/23wsqq2rs46n38r8w290895m07k6myqx-python3.13-jsonschema-4.26.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8c8y7zd2iq8g0hd1li3ifsjglhmcmgz0-python3.13-starlette-1.7.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/chrj5w2xk55jabn7k3j7kh883w7ygg8d-python3.13-httpx-0.28.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/knyi0hla7qg1jgiz1rh7d9x7bqc423mf-python3.13-lsprotocol-2025.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8vsp9rl1743q4pvcjah4m55w0l3g18ym-python3.13-prompt-toolkit-3.0.53&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/y426s7bczafh206slml2l02412ijgcwa-python3.13-natsort-8.4.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/6ibwmwrbrq3c86fmbkis69n94bwprv5p-python3.13-nanobind-2.13.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/93wi6gvn19m23m8hj7rngvhqsfrjqf53-python3.13-aiodns-4.0.4&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/c0yzmd</pre>
