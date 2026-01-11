From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] direwolf: 1.7 -> 1.8.1
Date: Sun, 11 Jan 2026 20:02:54 +0000
Message-ID: <479117.c3735635661@nixpkgs.nixlore.dev>
In-Reply-To: <479117@nixpkgs.nixlore.dev>
References: <479117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479117#issuecomment-3735635661
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479117`
Commit: `f5e0041fc9b35ee7e086fa79baf388afba48d7a1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- direwolf-unstable

  :white_check_mark: 3 packages built:

- direwolf
- openwebrx
- openwebrx.dist

---

Error logs: `x86_64-linux`

direwolf-unstable
<pre>copying path &#x27;/nix/store/yj5g8bzhjr6mnig9df5bjd1sk1346g6m-dav1d-1.5.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/d6kap0w5wi1pf7j60zb0kp1bbsgn282q-alsa-ucm-conf-1.2.14&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/zwc7bb5s3w14i7wilssq10ngl14849fw-gobject-introspection-wrapped-1.86.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/6334pjf6w2q623rgvwi499qaiym1p6yv-python3-3.11.14&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/0jcl52a5dlf67mp74nnwdjv1wa1z92sp-python3.13-pycairo-1.28.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/v23ksf8i6hx7hzn40c2cmmspzibnsr88-udev-check-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/nscc562m3qfjkzd458w3f3g5k092wgar-python3.13-pygobject-3.54.5&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/mc1wzvr5f2h3g49wmb6pjvcnngxvx9kp-tcl-8.6.16&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ym20as534chxrm2vpm6myj1xc0gg26ys-python3.13-pyserial-3.5&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8gz43a07r76vahgqlx88iz9yi22shdv0-librsvg-2.61.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/f0mf3rlv29ql40qx36kqd2jzabd1m0s0-alsa-lib-1.2.14&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/gas0gnlx3kwfskfa0rs1dlls7v311m23-gpsd-3.27.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/7s5yml5zzmcs11brgbrjj47npr0nw8mw-alsa-lib-1.2.14-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/139h5knn6p94j6nrpbprr2wjnd3m196v-hamlib-3.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
Using udevCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/nx2jfmp1k9vmlqqfnqygch4a3gkab9yh-source
source root is source
Running phase: patchPhase
substituteStream() in derivation direwolf-1.8.1-unstable-2026-01-08: ERROR: pattern /usr/lib/udev/rules.d/ doesn&#x27;t match anything in file &#x27;conf/CMakeLists.txt&#x27;</pre>
