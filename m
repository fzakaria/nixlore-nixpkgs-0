From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 0.0.380 -> 0.0.382
Date: Sun, 18 Jan 2026 17:41:02 +0000
Message-ID: <480178.c3765534485@nixpkgs.nixlore.dev>
In-Reply-To: <480178@nixpkgs.nixlore.dev>
References: <480178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480178#issuecomment-3765534485
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480178`
Commit: [`1a9351a798daa2e01f19bf7a0132d9144e6b7d8e`](https://github.com/NixOS/nixpkgs/commit/1a9351a798daa2e01f19bf7a0132d9144e6b7d8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a9351a798daa2e01f19bf7a0132d9144e6b7d8e..pull/480178/head))
Merge: [`1359b1491df89ac942652d2138798c80d817ee7d`](https://github.com/NixOS/nixpkgs/commit/1359b1491df89ac942652d2138798c80d817ee7d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21115844158

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480178-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lgnj331ls6hmilw0ilq7bw49bwvhc4q2-github-copilot-cli-0.0.382
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480178-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rj57529cvhlcpwvxkvw3awaswli8kcq7-github-copilot-cli-0.0.382
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- github-copilot-cli

---

Error logs: `x86_64-darwin`

github-copilot-cli
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-3563-3436187699/ in /nix/store/7sczj28gv9wdm7chnc1mnps2czdadw2s-github-copilot-cli-0.0.382...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
patching script interpreter paths in /nix/store/7sczj28gv9wdm7chnc1mnps2czdadw2s-github-copilot-cli-0.0.382
stripping (with command strip and flags -S) in  /nix/store/7sczj28gv9wdm7chnc1mnps2czdadw2s-github-copilot-cli-0.0.382/lib /nix/store/7sczj28gv9wdm7chnc1mnps2czdadw2s-github-copilot-cli-0.0.382/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.382 in the output of the command /nix/store/7sczj28gv9wdm7chnc1mnps2czdadw2s-github-copilot-cli-0.0.382/bin/copilot --version
ERROR: SecItemCopyMatching failed -50
Did not find version 0.0.382 in the output of the command /nix/store/7sczj28gv9wdm7chnc1mnps2czdadw2s-github-copilot-cli-0.0.382/bin/copilot --help
ERROR: SecItemCopyMatching failed -50</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- github-copilot-cli

---

Error logs: `aarch64-darwin`

github-copilot-cli
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-8294-3951330981/ in /nix/store/g58mrza2dp9rmpjm13bba32ipwa2044q-github-copilot-cli-0.0.382...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
patching script interpreter paths in /nix/store/g58mrza2dp9rmpjm13bba32ipwa2044q-github-copilot-cli-0.0.382
stripping (with command strip and flags -S) in  /nix/store/g58mrza2dp9rmpjm13bba32ipwa2044q-github-copilot-cli-0.0.382/lib /nix/store/g58mrza2dp9rmpjm13bba32ipwa2044q-github-copilot-cli-0.0.382/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.382 in the output of the command /nix/store/g58mrza2dp9rmpjm13bba32ipwa2044q-github-copilot-cli-0.0.382/bin/copilot --version
ERROR: SecItemCopyMatching failed -50
Did not find version 0.0.382 in the output of the command /nix/store/g58mrza2dp9rmpjm13bba32ipwa2044q-github-copilot-cli-0.0.382/bin/copilot --help
ERROR: SecItemCopyMatching failed -50</pre>
