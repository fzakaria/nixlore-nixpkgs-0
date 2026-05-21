From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scrot: modernize, adopt
Date: Thu, 21 May 2026 06:28:33 +0000
Message-ID: <520768.c4505390142@nixpkgs.nixlore.dev>
In-Reply-To: <520768@nixpkgs.nixlore.dev>
References: <520768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520768#issuecomment-4505390142
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520768`
Commit: [`2e8d74827a7ef5b92ddf855b5fb33a610569f9f1`](https://github.com/NixOS/nixpkgs/commit/2e8d74827a7ef5b92ddf855b5fb33a610569f9f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e8d74827a7ef5b92ddf855b5fb33a610569f9f1..pull/520768/head))
Merge: [`6a7c1a628d1815a5930630541cfb472c04814f3d`](https://github.com/NixOS/nixpkgs/commit/6a7c1a628d1815a5930630541cfb472c04814f3d)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/26209263994

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520768-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/aph2a9fabadx8cbnfnlvvpy76m9mn8h0-gscreenshot-3.11.1 \
  /nix/store/a3yy3h8psh7cvfllpcxqmkly786spywg-gscreenshot-3.11.1-dist \
  /nix/store/z2gr8f0ni6w1lp8jh9aaqmwxhgnkg068-i3lock-fancy-unstable-2023-04-28 \
  /nix/store/n4i7mk8g4yjpa4dscs3qx6wh726121v2-imgur-screenshot-2.0.0 \
  /nix/store/8i9rznkd12flprf29bk1gxc96rwalz2w-python3.12-napari-0.7.0 \
  /nix/store/m8s6p71qk3sd0lk6fv13hl2g1j4hi78x-python3.12-napari-0.7.0-dist \
  /nix/store/2f9rg1nkrnawzmrvakhmpsfqp0icsnlk-python3.13-napari-0.7.0 \
  /nix/store/ks3x9z9gi8h9igsd4yk1jhs13j89mc7x-python3.13-napari-0.7.0-dist \
  /nix/store/kpm7pjvjdw99vpafb9zdi22bp0xkkp4l-python3.13-pyautogui-0.9.53 \
  /nix/store/hwaf99rijk6clpf5yqq5bndpid9d320a-python3.13-pyautogui-0.9.53-dist \
  /nix/store/bwxjw507h9apqcp6snf81nqbq17m64nr-python3.13-pyscreeze-0.1.26 \
  /nix/store/cvk1x10mzfyqamiqbr9dwh0c2ga33h3i-python3.13-pyscreeze-0.1.26-dist \
  /nix/store/353nq56n6bka6jrnkmnva51rc1nvh2ri-python3.14-napari-0.7.0 \
  /nix/store/zyk4268dy5nc39d183f9jgjz3lxnxmhk-python3.14-napari-0.7.0-dist \
  /nix/store/vj5x8dpwsqwmbhjgzm3kkdhbmbr167ab-python3.14-pyautogui-0.9.53 \
  /nix/store/7pxsrfnniv0nnjbkh9br0w4y9jqlzi2g-python3.14-pyautogui-0.9.53-dist \
  /nix/store/hhpcypqpqcc8m674bqar3hc1h9b3pnj3-python3.14-pyscreeze-0.1.26 \
  /nix/store/53yv5rzsqc0v2s91pd13b9ydfashxmxk-python3.14-pyscreeze-0.1.26-dist \
  /nix/store/fkjcjs51vnhsvk97r2jn97vqfrylq971-scrot-1.12.1 \
  /nix/store/qkhb41jx1hkvjwyicncbmj0lbh6478fv-textsnatcher-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520768-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/bl6prpjw9m7g3a4hm65ja37bbh0k3dnq-gscreenshot-3.11.1 \
  /nix/store/k9vipjhmaxh72hss8m80nis40c8w5djn-gscreenshot-3.11.1-dist \
  /nix/store/vh14gr86nk8k60lv178jwzs4jaxl8wg1-i3lock-fancy-unstable-2023-04-28 \
  /nix/store/cq46ri7pn09xlgzminpl3qa2kv2qx8ll-imgur-screenshot-2.0.0 \
  /nix/store/4i6xlycagwfqqy7iacczvvcmfc5n4r17-python3.12-napari-0.7.0 \
  /nix/store/76jh9l0wjfxkjj7glddzd5q52wzndw20-python3.12-napari-0.7.0-dist \
  /nix/store/nm9yvr7rn7wq4n169zjrs5hq87lzykwc-python3.13-napari-0.7.0 \
  /nix/store/7m0f7p6bwmzq9qwv6c8vjy4ac9vj1c1d-python3.13-napari-0.7.0-dist \
  /nix/store/wawv6dm46wb26hikq6v5ba794jjlzm0f-python3.13-pyautogui-0.9.53 \
  /nix/store/l7nyc7ais7lqly4shdznbxah9vn530iz-python3.13-pyautogui-0.9.53-dist \
  /nix/store/v9gms8snyc01999n76gr8h1s2w4z4np6-python3.13-pyscreeze-0.1.26 \
  /nix/store/jnfxx1alx1g5089f53cdrq9cajlp06jw-python3.13-pyscreeze-0.1.26-dist \
  /nix/store/73gm6hf2vyz2gzpf5g5617wj3z00d96n-python3.14-napari-0.7.0 \
  /nix/store/wyz9r6g5n1c7kslr9sjli0s8krgsjr9c-python3.14-napari-0.7.0-dist \
  /nix/store/syvhv934a326gzlax28kfx61pk6bxdrc-python3.14-pyautogui-0.9.53 \
  /nix/store/vp3ibsnwwqacr6xvi9jjjbzrv7c5gv7s-python3.14-pyautogui-0.9.53-dist \
  /nix/store/l2r0wnpiln7ijli9rya4j3cjzfy7jjsf-python3.14-pyscreeze-0.1.26 \
  /nix/store/aizl13yikca0pykb1i2w8ihvg8zrc91q-python3.14-pyscreeze-0.1.26-dist \
  /nix/store/vs808mryaqgg9n9s8zpgs05a7l28j1mf-scrot-1.12.1 \
  /nix/store/74khq7b4rfwpgj0k7fj09cl09sk6vmcd-textsnatcher-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- gscreenshot
- gscreenshot.dist
- i3lock-fancy
- imgur-screenshot
- napari
- napari.dist
- python313Packages.napari
- python313Packages.napari.dist
- python313Packages.pyautogui
- python313Packages.pyautogui.dist
- python313Packages.pyscreeze
- python313Packages.pyscreeze.dist
- python314Packages.napari
- python314Packages.napari.dist
- python314Packages.pyautogui
- python314Packages.pyautogui.dist
- python314Packages.pyscreeze
- python314Packages.pyscreeze.dist
- scrot
- textsnatcher

---
### `aarch64-linux`

  :white_check_mark: 20 packages built:

- gscreenshot
- gscreenshot.dist
- i3lock-fancy
- imgur-screenshot
- napari
- napari.dist
- python313Packages.napari
- python313Packages.napari.dist
- python313Packages.pyautogui
- python313Packages.pyautogui.dist
- python313Packages.pyscreeze
- python313Packages.pyscreeze.dist
- python314Packages.napari
- python314Packages.napari.dist
- python314Packages.pyautogui
- python314Packages.pyautogui.dist
- python314Packages.pyscreeze
- python314Packages.pyscreeze.dist
- scrot
- textsnatcher

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
