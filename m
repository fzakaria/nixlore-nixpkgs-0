From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.26 -> 1.0.51
Date: Fri, 29 May 2026 17:11:55 +0000
Message-ID: <522591.c4577853412@nixpkgs.nixlore.dev>
In-Reply-To: <522591@nixpkgs.nixlore.dev>
References: <522591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522591#issuecomment-4577853412
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522591`
Commit: `c90787974c40cc5c444a6d5fcd5a8a94477ed8b8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- github-copilot-cli

---

Error logs: `x86_64-linux`

github-copilot-cli
<pre>skipping /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linux-arm64/runtime.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linux-arm64/pty.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linux-arm64/keytar.node because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/foundry-local-sdk/node_modules/foundry-local-sdk/prebuilds/linux-x64/foundry_local_napi.node
setting interpreter of /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/mxc-bin/x64/lxc-exec
searching for dependencies of /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/mxc-bin/x64/lxc-exec
    libgcc_s.so.1 -&gt; found: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
skipping /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/mxc-bin/arm64/lxc-exec because its architecture (AArch64) differs from target (x64)
auto-patchelf: 8 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linuxmusl-arm64/keytar.node
error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linuxmusl-x64/keytar.node
warn: auto-patchelf ignoring missing libX11.so.6 wanted by /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linux-x64/computer.node
warn: auto-patchelf ignoring missing libXtst.so.6 wanted by /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linux-x64/computer.node
warn: auto-patchelf ignoring missing libjpeg.so.8 wanted by /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linux-x64/computer.node
warn: auto-patchelf ignoring missing libpng16.so.16 wanted by /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linux-x64/computer.node
warn: auto-patchelf ignoring missing libpipewire-0.3.so.0 wanted by /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linux-x64/computer.node
warn: auto-patchelf ignoring missing libei.so.1 wanted by /nix/store/b98pmkp11llw6gbbfd0klgh94avpy3yk-github-copilot-cli-1.0.51/lib/github-copilot-cli/prebuilds/linux-x64/computer.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
