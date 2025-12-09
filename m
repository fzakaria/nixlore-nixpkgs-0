From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfs4: 0.7.0 -> 0.8.0
Date: Tue, 09 Dec 2025 18:03:29 +0000
Message-ID: <469359.c3633561504@nixpkgs.nixlore.dev>
In-Reply-To: <469359@nixpkgs.nixlore.dev>
References: <469359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469359#issuecomment-3633561504
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469359`
Commit: [`13992abc9da51930b682967bba499fe74cae666c`](https://github.com/NixOS/nixpkgs/commit/13992abc9da51930b682967bba499fe74cae666c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13992abc9da51930b682967bba499fe74cae666c..pull/469359/head))
Merge: [`65c53cdb76834f4dc165d04b658f9f1f727a19fa`](https://github.com/NixOS/nixpkgs/commit/65c53cdb76834f4dc165d04b658f9f1f727a19fa)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20073175542

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469359-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c1rzacnhggkkjm778r0wcpdpyicr99wc-carburetor-5.1.1 \
  /nix/store/b2k1gxhbqik3j1czvdjjv3yaknhqv468-ivpn-service-3.14.34 \
  /nix/store/ncc0idaqg05i9rbbn6rm8j20563g3vip-ivpn-ui-3.14.34 \
  /nix/store/3dsxxq0qacc68kskmg44z702jl76zzvl-obfs4-0.8.0 \
  /nix/store/ff11slspx6xkdb1ncmljayvr9af0lv1s-onionshare-2.6.3 \
  /nix/store/hacrmk9xbic7nimfqy79g94cyfzxg5k0-onionshare-2.6.3-dist \
  /nix/store/gi6q8pi8vq19f1cyjg8hjxdzm3m1cf4g-onionshare-cli-2.6.3 \
  /nix/store/dc5iw4ghjgjqxjd01kws5w2n3qgqzhvz-onionshare-cli-2.6.3-dist \
  /nix/store/60i5rj4jxdcipi6cbbxm0gjs6njhskrl-tractor-5.1.0 \
  /nix/store/cpihhya58i3scw3sa413vxqkmgpjcxa8-tractor-5.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469359-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/460cszqp0k1m2df37dz78hrfxfjbwsqy-carburetor-5.1.1 \
  /nix/store/fq2dfbpfhm5nmsshl2saw36gf18z8flh-ivpn-service-3.14.34 \
  /nix/store/1xgimr4cjqp55s76b0cq5y1wf5i5s82j-obfs4-0.8.0 \
  /nix/store/cra1fqz2d2gyp52dpwyyfsvvn2d9cifs-onionshare-cli-2.6.3 \
  /nix/store/wflbz1zp4khrqcm5sckxmgacaxsxanna-onionshare-2.6.3 \
  /nix/store/b3gby29y4a6a2sgzq0vhkhi8b4fkxgp8-onionshare-2.6.3-dist \
  /nix/store/cmd6wjgl32zx86h6m5g47s82ix3lgz5r-onionshare-cli-2.6.3-dist \
  /nix/store/11c0lhrjpszygl646f49lbj4ylvk6y7x-tractor-5.1.0 \
  /nix/store/kfr43xbl6zdlvc2q812nhg0za7k896mn-tractor-5.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469359-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fjcfmqkhqjv3idakmxxxw85qn3xjclzn-obfs4-0.8.0 \
  /nix/store/92xac484l8i8n3d0cx2ywariyp0ajscz-onionshare-cli-2.6.3 \
  /nix/store/w7w6sx9w55ij3hxmw6yxj0g3x1jqzfxj-onionshare-cli-2.6.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469359-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l9l8xhpp7ajrk3bsz9krjki8vvqs9hr5-obfs4-0.8.0 \
  /nix/store/rys3nbb0sb1qcbmf6pfvd1cl4w0gd1my-onionshare-cli-2.6.3 \
  /nix/store/y8ndjgpmv1rnh603dzysq751k1ihg6lb-onionshare-cli-2.6.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- carburetor
- ivpn-service
- ivpn-ui
- obfs4
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- tractor
- tractor.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- carburetor
- ivpn-service
- obfs4
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- tractor
- tractor.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- obfs4
- onionshare
- onionshare.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- obfs4
- onionshare
- onionshare.dist
