From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Sun, 01 Mar 2026 14:57:58 +0000
Message-ID: <494568.c3980166677@nixpkgs.nixlore.dev>
In-Reply-To: <494568@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#issuecomment-3980166677
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494568`
Commit: [`481a77a7530649479f8466ff7b32ca4e8d2c531e`](https://github.com/NixOS/nixpkgs/commit/481a77a7530649479f8466ff7b32ca4e8d2c531e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/481a77a7530649479f8466ff7b32ca4e8d2c531e..pull/494568/head))
Merge: [`9b6ca945fc43805ac81ed0cef9d42d4307b4fdca`](https://github.com/NixOS/nixpkgs/commit/9b6ca945fc43805ac81ed0cef9d42d4307b4fdca)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22545832158

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494568-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xf8afkkjmck4qjrhm76z20q1l2f9slq6-hat-trie-0.7.1 \
  /nix/store/z162wpfsr0fiagnjhz2pr7v1l4gip0s7-kvrocks-2.15.0 \
  /nix/store/j3yyi4axqn19f50r01qagcqs3fjc77ac-kvrocks-test-hook \
  /nix/store/hrkx1lrnsjy2y3ax59mnwwd5fdijmm13-kvrocks_exporter-1.0.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494568-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qngyxy1dx82icrpkl00zpr99c63iwxri-hat-trie-0.7.1 \
  /nix/store/8wrk59vww2wqp720ngzij0dhgbldcmx3-kvrocks-2.15.0 \
  /nix/store/5yy6b17h4bcxl8vl7izcgv1gp5zns23d-kvrocks-test-hook \
  /nix/store/49s5vvpfdd3wll2yprxclax9vfbn5c9q-kvrocks_exporter-1.0.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494568-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/zmkjxwq9nj15b0jfyycm7xa4nmiy322w-hat-trie-0.7.1 \
  /nix/store/77371x1dv0ahncdavr5cnc1s1dzizqp8-kvrocks-2.15.0 \
  /nix/store/mvgmb61qiw8pn1z1wkjq01w9jg0sb0c8-kvrocks-test-hook \
  /nix/store/aivsgwdw565kh0hvvidsqahvczwwrrqk-kvrocks_exporter-1.0.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494568-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/f6zdi1fvdpxmimg9pgvqjjsg47p3y91h-hat-trie-0.7.1 \
  /nix/store/ljwgbzlcxb55c05md69v85m7inqchkqd-kvrocks-2.15.0 \
  /nix/store/ih3aihm2jmq07vs9fda1b7ng78fr8zvc-kvrocks-test-hook
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- prometheus-kvrocks-exporter

  :white_check_mark: 3 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook

---

Error logs: `aarch64-darwin`

prometheus-kvrocks-exporter
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
Building subPackage ./exporter
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
starting kvrocks
waiting for kvrocks to be ready
Could not connect to Valkey at /nix/build/nix-18905-4213464592/run/kvrocks.sock: No such file or directory
[2026-03-01T14:56:42.190298+00:00][I][main.cc:168] kvrocks version 2.15.0
Could not connect to Valkey at /nix/build/nix-18905-4213464592/run/kvrocks.sock: No such file or directory
kvrocks exited before becoming ready
/nix/store/nssnpv7ghq4f1fdm41q304dmak5aanjv-stdenv-darwin/setup: line 1: 21015 Trace/BPT trap: 5          /nix/store/ljwgbzlcxb55c05md69v85m7inqchkqd-kvrocks-2.15.0/bin/kvrocks -c &quot;$KVROCKS_CONF&quot;</pre>
