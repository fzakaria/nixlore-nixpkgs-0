From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: 2.14.0.3 -> 2.14.0.7
Date: Fri, 17 Oct 2025 05:15:13 +0000
Message-ID: <452817.c3413922085@nixpkgs.nixlore.dev>
In-Reply-To: <452817@nixpkgs.nixlore.dev>
References: <452817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452817#issuecomment-3413922085
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452817`
Commit: [`349594b6f08268265cd5782098b3a0228aef102d`](https://github.com/NixOS/nixpkgs/commit/349594b6f08268265cd5782098b3a0228aef102d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/349594b6f08268265cd5782098b3a0228aef102d..pull/452817/head))
Merge: [`426e9359f766d071d5b2d60721835a8b3f226995`](https://github.com/NixOS/nixpkgs/commit/426e9359f766d071d5b2d60721835a8b3f226995)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18583022516

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452817-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/72vsrzkb4112axvfhag9dwf96sxc0alc-reaper-sws-extension-2.14.0.7 \
  /nix/store/0136lbd7ahdr8iynvygij517kcvalwyf-pkgs-lib-formats-tests
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452817-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r76ahv6xzv8b7w2r34wbcakhr51vy1aj-reaper-sws-extension-2.14.0.7 \
  /nix/store/xd165bcc6spr2nfkdplsvp6dbg10n6wa-pkgs-lib-formats-tests
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452817-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0757k810ra2pdfh4vs4nayn118xw88i-pkgs-lib-formats-tests
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452817-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yi65cskmal65cbd0sir72525lx4q1srp-pkgs-lib-formats-tests
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- reaper-sws-extension
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- reaper-sws-extension
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reaper-sws-extension

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `x86_64-darwin`

reaper-sws-extension
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: missing file operand
Try &#x27;install --help&#x27; for more information.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reaper-sws-extension

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

reaper-sws-extension
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: missing file operand
Try &#x27;install --help&#x27; for more information.</pre>
