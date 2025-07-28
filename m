From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neotest-ctest: init at 2025-07-02
Date: Mon, 28 Jul 2025 12:52:38 +0000
Message-ID: <429061.c3127096815@nixpkgs.nixlore.dev>
In-Reply-To: <429061@nixpkgs.nixlore.dev>
References: <429061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429061#issuecomment-3127096815
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429061`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16569468337

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.neotest-ctest

---

Error logs: `x86_64-linux`

vimPlugins.neotest-ctest
<pre>	...ugin-neotest-ctest-2025-07-02/lua/neotest-ctest/init.lua:1: in main chunk
	[C]: in function 'require'
	[string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: neotest-ctest

======================================================
No successful require checks.

Require check failed for the following modules:
  - neotest-ctest.config
  - neotest-ctest.ctest
  - neotest-ctest.framework.catch2
  - neotest-ctest.framework.doctest
  - neotest-ctest.framework.gtest
  - neotest-ctest.framework.init
  - neotest-ctest

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.neotest-ctest

---

Error logs: `aarch64-linux`

vimPlugins.neotest-ctest
<pre>	...ugin-neotest-ctest-2025-07-02/lua/neotest-ctest/init.lua:1: in main chunk
	[C]: in function 'require'
	[string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: neotest-ctest

======================================================
No successful require checks.

Require check failed for the following modules:
  - neotest-ctest.config
  - neotest-ctest.ctest
  - neotest-ctest.framework.catch2
  - neotest-ctest.framework.doctest
  - neotest-ctest.framework.gtest
  - neotest-ctest.framework.init
  - neotest-ctest

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vimPlugins.neotest-ctest

---

Error logs: `x86_64-darwin`

vimPlugins.neotest-ctest
<pre>	...in-neotest-ctest-2025-07-02/lua/neotest-ctest/config.lua:1: in main chunk
	[C]: in function 'require'
	[string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: neotest-ctest.config

======================================================
No successful require checks.

Require check failed for the following modules:
  - neotest-ctest.ctest
  - neotest-ctest
  - neotest-ctest.framework.init
  - neotest-ctest.framework.doctest
  - neotest-ctest.framework.catch2
  - neotest-ctest.framework.gtest
  - neotest-ctest.config

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vimPlugins.neotest-ctest

---

Error logs: `aarch64-darwin`

vimPlugins.neotest-ctest
<pre>	...in-neotest-ctest-2025-07-02/lua/neotest-ctest/config.lua:1: in main chunk
	[C]: in function 'require'
	[string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: neotest-ctest.config

======================================================
No successful require checks.

Require check failed for the following modules:
  - neotest-ctest.ctest
  - neotest-ctest
  - neotest-ctest.framework.init
  - neotest-ctest.framework.doctest
  - neotest-ctest.framework.catch2
  - neotest-ctest.framework.gtest
  - neotest-ctest.config

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
