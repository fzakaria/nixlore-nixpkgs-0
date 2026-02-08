From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro: 0.8.206 -> 0.9.2
Date: Sun, 08 Feb 2026 00:42:16 +0000
Message-ID: <487587.c3865846015@nixpkgs.nixlore.dev>
In-Reply-To: <487587@nixpkgs.nixlore.dev>
References: <487587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487587#issuecomment-3865846015
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487587`
Commit: [`b72c6a129fec1404717ea3d934ad39f49e02fb46`](https://github.com/NixOS/nixpkgs/commit/b72c6a129fec1404717ea3d934ad39f49e02fb46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b72c6a129fec1404717ea3d934ad39f49e02fb46..pull/487587/head))
Merge: [`0ef8b19c6f67275862bc2f57ddebd112b113c481`](https://github.com/NixOS/nixpkgs/commit/0ef8b19c6f67275862bc2f57ddebd112b113c481)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21789481525

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487587-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qhdihzqcpy8ihl2zpfh6qh05gnl1hzqw-kiro-0.9.2 \
  /nix/store/cqy120wbk7alfcjghyss74nnb8jgbvhj-kiro-0.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kiro
- kiro-fhs

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kiro

---

Error logs: `x86_64-darwin`

kiro
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/cwc2mz4vyipmm9ijjxcddsnx5n6dmzls-kiro-ide-0.9.2-stable-darwin-x64.dmg
do not know how to unpack source archive /nix/store/cwc2mz4vyipmm9ijjxcddsnx5n6dmzls-kiro-ide-0.9.2-stable-darwin-x64.dmg</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kiro

---

Error logs: `aarch64-darwin`

kiro
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/z1xw5ndy4hwfcxlafpfz339bfrlxdy8i-kiro-ide-0.9.2-stable-darwin-arm64.dmg
do not know how to unpack source archive /nix/store/z1xw5ndy4hwfcxlafpfz339bfrlxdy8i-kiro-ide-0.9.2-stable-darwin-arm64.dmg</pre>
