From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper-sws-extension: 2.14.0.3 -> 2.14.0.7
Date: Fri, 17 Oct 2025 20:21:12 +0000
Message-ID: <449183.c3416981006@nixpkgs.nixlore.dev>
In-Reply-To: <449183@nixpkgs.nixlore.dev>
References: <449183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449183#issuecomment-3416981006
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449183`
Commit: [`24f0b50927e13873a91e8080d31f042aec456e52`](https://github.com/NixOS/nixpkgs/commit/24f0b50927e13873a91e8080d31f042aec456e52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24f0b50927e13873a91e8080d31f042aec456e52..pull/449183/head))
Merge: [`085a9865a500ef11c5a41ddc831f1abfcbb05c25`](https://github.com/NixOS/nixpkgs/commit/085a9865a500ef11c5a41ddc831f1abfcbb05c25)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18603763242

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449183-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wpldipsf96wq09gyvgc8niwx0fp7n9wm-reaper-sws-extension-2.14.0.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449183-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgqp8krbj4p545j6871cjghagf491myp-reaper-sws-extension-2.14.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reaper-sws-extension

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reaper-sws-extension

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reaper-sws-extension

---

Error logs: `x86_64-darwin`

reaper-sws-extension
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/f68jrdzl5qyixcn1k9a007glbqjvsv2h-reaper_sws-x86_64.dylib
unpacking source archive /nix/store/5hd3674ldcj29zc0idkg0g7mg0af03p3-sws_python64.py
unpacking source archive /nix/store/14k1045ia797nmyb7gr0x17fxlxl5n6h-sws_python32.py
unpacker appears to have produced no directories</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reaper-sws-extension

---

Error logs: `aarch64-darwin`

reaper-sws-extension
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/94f6h6bifpih88hyvffhnrwvf7jw6nnk-reaper_sws-arm64.dylib
unpacking source archive /nix/store/5hd3674ldcj29zc0idkg0g7mg0af03p3-sws_python64.py
unpacking source archive /nix/store/14k1045ia797nmyb7gr0x17fxlxl5n6h-sws_python32.py
unpacker appears to have produced no directories</pre>
