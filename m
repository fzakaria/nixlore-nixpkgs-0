From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion-app: 0.0.20 -> 0.0.21-unstable-2025-07-11
Date: Sun, 05 Oct 2025 00:53:51 +0000
Message-ID: <448630.c3368643038@nixpkgs.nixlore.dev>
In-Reply-To: <448630@nixpkgs.nixlore.dev>
References: <448630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448630#issuecomment-3368643038
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev HEAD`
Commit: `330d9de282fdbb3d4b94104cd153d22562265b30`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.lenovo-legion-module
- linuxKernel.packages.linux_5_4.lenovo-legion-module

  :white_check_mark: 13 packages built:

- lenovo-legion
- lenovo-legion.dist
- linuxKernel.packages.linux_5_15.lenovo-legion-module
- linuxKernel.packages.linux_6_1.lenovo-legion-module
- linuxKernel.packages.linux_6_12.lenovo-legion-module
- linuxKernel.packages.linux_hardened.lenovo-legion-module (linuxKernel.packages.linux_6_12_hardened.lenovo-legion-module)
- linuxKernel.packages.linux_6_16.lenovo-legion-module
- linuxKernel.packages.linux_6_17.lenovo-legion-module
- linuxKernel.packages.linux_6_6.lenovo-legion-module
- linuxKernel.packages.linux_lqx.lenovo-legion-module
- linuxKernel.packages.linux_xanmod.lenovo-legion-module
- linuxKernel.packages.linux_xanmod_latest.lenovo-legion-module (linuxKernel.packages.linux_xanmod_stable.lenovo-legion-module)
- linuxKernel.packages.linux_zen.lenovo-legion-module

**Summary**: ✅ 13 packages built successfully, 2 packages marked broken (expected for older kernel versions). The nixpkgs-review confirms that all dependent packages build correctly with the updated lenovo-legion-app.
