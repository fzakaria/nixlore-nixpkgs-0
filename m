From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.triton: 3.5.0 -> 3.5.1; python3Packages.torch: 2.8.0 -> 2.9.0
Date: Sat, 15 Nov 2025 13:26:13 +0000
Message-ID: <461241.c3536489038@nixpkgs.nixlore.dev>
In-Reply-To: <461241@nixpkgs.nixlore.dev>
References: <461241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461241#issuecomment-3536489038
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461241 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python312Packages.torch.tests --package python313Packages.torch.tests`
Commit: `c7e8b47d26fe14a697e80811f3566f7f645ca7fb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python312Packages.torch.tests.mnist-example

  :white_check_mark: 7 packages built:

- python312Packages.torch.tests.compileCpu
- python312Packages.torch.tests.tester-compileCpu
- python312Packages.torch.tests.tester-compileCuda
- python312Packages.torch.tests.tester-compileRocm
- python312Packages.torch.tests.tester-cudaAvailable
- python312Packages.torch.tests.tester-rocmAvailable
- python313Packages.torch.tests.mnist-example

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python312Packages.torch.tests.mnist-example

  :white_check_mark: 5 packages built:

- python312Packages.torch.tests.compileCpu
- python312Packages.torch.tests.tester-compileCpu
- python312Packages.torch.tests.tester-compileCuda
- python312Packages.torch.tests.tester-cudaAvailable
- python313Packages.torch.tests.mnist-example

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- python312Packages.torch.tests.mnist-example

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python312Packages.torch.tests.mnist-example

---

Error logs: `x86_64-linux`

python312Packages.torch.tests.mnist-example
<pre>Traceback (most recent call last):
  File &quot;/nix/store/05pxdf1nh2f3zapzhd43bwhc6sd94v1g-test_mnist&quot;, line 2, in &lt;module&gt;
    import torch
ModuleNotFoundError: No module named &#x27;torch&#x27;</pre>

---

Error logs: `aarch64-linux`

python312Packages.torch.tests.mnist-example
<pre>Traceback (most recent call last):
  File &quot;/nix/store/s1fjcjv6ch43pjzlv7dwj7iz1rdnpyxp-test_mnist&quot;, line 2, in &lt;module&gt;
    import torch
ModuleNotFoundError: No module named &#x27;torch&#x27;</pre>

---

Error logs: `x86_64-darwin`

python312Packages.torch.tests.mnist-example
<pre>Traceback (most recent call last):
  File &quot;/nix/store/39cnl33334nv435dmnm1i229ns24n0da-test_mnist&quot;, line 2, in &lt;module&gt;
    import torch
ModuleNotFoundError: No module named &#x27;torch&#x27;</pre>

---

Error logs: `aarch64-darwin`

python312Packages.torch.tests.mnist-example
<pre>Traceback (most recent call last):
  File &quot;/nix/store/37x9vvc6zcgdi5snliirxynv8wbx1v0c-test_mnist&quot;, line 2, in &lt;module&gt;
    import torch
ModuleNotFoundError: No module named &#x27;torch&#x27;</pre>
