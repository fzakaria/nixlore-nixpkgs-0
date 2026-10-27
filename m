From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyngrok: 9.0.3 -> 9.1.0
Date: Tue, 27 Oct 2026 20:27:03 +0000
Message-ID: <579399.c6452755571@nixpkgs.nixlore.dev>
In-Reply-To: <579399@nixpkgs.nixlore.dev>
References: <579399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579399#issuecomment-6452755571
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 579399`
Commit: [`b59250c8c86aa69bca400faceab118f7ed20e68f`](https://github.com/NixOS/nixpkgs/commit/b59250c8c86aa69bca400faceab118f7ed20e68f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b59250c8c86aa69bca400faceab118f7ed20e68f..pull/579399/head))
Merge: [`93a3f8aa1d816e18a0ca134ca1ba64024564c4f3`](https://github.com/NixOS/nixpkgs/commit/93a3f8aa1d816e18a0ca134ca1ba64024564c4f3)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/40576758330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/an94h4a6l8bypam0aajg5lk2wpa12s8m-python3.14-meshcat-0.3.2-dist \
  /nix/store/b7liqnbvkbhamv2fn0f7377579fawjaj-python3.14-pyngrok-9.1.0-dist \
  /nix/store/fgq3hhnw4g961xmydp98wall4cg4mb8q-python3.13-kopf-1.45.1 \
  /nix/store/qd3ccdaw7mbvp1zhbpwpkj7a6p9a5vkb-python3.13-meshcat-0.3.2-dist \
  /nix/store/664r02gwapj3m6ppijnl9kqivm5fw4hm-python3.14-twilio-9.12.0-dist \
  /nix/store/0x7516kgic5bipy7qdwbncxf9yp7wank-python3.13-pyngrok-9.1.0 \
  /nix/store/rskccz6q5b6m8rfn65ng5z3wfhp1fr72-python3.14-pyngrok-9.1.0 \
  /nix/store/zcr151mqvb9a6ag0bh8a61xdilkp5rzv-python3.13-twilio-9.12.0 \
  /nix/store/ky59kqjwqn8kdzkqwwn6ky5irm1yhbdf-authentik-2026.5.6 \
  /nix/store/zrm9v53c64cv9f95vf2fi7a4imn4cp08-python3.13-pyngrok-9.1.0-dist \
  /nix/store/zfli5kd3bsvdr2av1k9plsprrmjrd9c9-python3.13-kopf-1.45.1-dist \
  /nix/store/8zm8rfpxcq77sw6mfa85f618riifj2an-python3.13-twilio-9.12.0-dist \
  /nix/store/7r28m2fzaycn4mm487vim7caqpdnjhgp-python3.14-meshcat-0.3.2 \
  /nix/store/a6scxfd01cyji3wiq4ipmrqwbnsliqg8-python3.13-meshcat-0.3.2 \
  /nix/store/j4ffbc5gn6xi71aysn07yb489azmzbyc-python3.14-kopf-1.45.1-dist \
  /nix/store/lzrjzl9n13v6rrhblw4b5k1wp81i51ih-python3.14-twilio-9.12.0 \
  /nix/store/kdl75p45h4gl6qnsj5ah7bgb3qaiqhlh-python3.14-kopf-1.45.1 \
  /nix/store/z9cm66jzk6k9py3dp2wbksbj5j2g8c6m-homeassistant-test-twilio-2026.10.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/3052sxkdb2w1i3njf95jl0vifxph4mbp-python3.13-kopf-1.45.1 \
  /nix/store/w8607njnfykl71y1cxfn59avxxvb881n-homeassistant-test-twilio-2026.10.4 \
  /nix/store/jfyw27ryh30p82jfmivwbphzl3ckv3fj-python3.13-kopf-1.45.1-dist \
  /nix/store/p735isp0hs9ckvjwp81k07hxpnq4909h-python3.14-pyngrok-9.1.0 \
  /nix/store/j8j0lxl4dkvylnwfcbpzmy5fpm7mn5rl-python3.13-pyngrok-9.1.0 \
  /nix/store/0rxy2hcpw91ajm5p6z50fd2wm70xlip2-python3.14-kopf-1.45.1 \
  /nix/store/d4wwpyvy0gblx9fk8a052wamx1n00wmq-python3.13-meshcat-0.3.2 \
  /nix/store/gmlvbiigv18canzg4nk9wq838z4675p7-python3.13-twilio-9.12.0 \
  /nix/store/zm5xxlza3fk5kwlncx3ziy832sgf7xf4-python3.13-twilio-9.12.0-dist \
  /nix/store/3za1jj71jln5ny2n3hz8qb13wk6qir0p-python3.14-meshcat-0.3.2-dist \
  /nix/store/4l8jfm51bljhsyjbvhdw3nv3qn7gsbs8-python3.13-meshcat-0.3.2-dist \
  /nix/store/6z5gvsbwkpajzx9ib02pmcqizkcvch5m-python3.14-twilio-9.12.0 \
  /nix/store/cq244qn7abyfi2m2pfc06faskfvm02vy-python3.14-pyngrok-9.1.0-dist \
  /nix/store/r804nlmlydz25m2vxv83brx0n13sgw27-python3.13-pyngrok-9.1.0-dist \
  /nix/store/yhrsanafrlm8is5lm7wkfwaq6r1yn0mw-authentik-2026.5.6 \
  /nix/store/aryc7pdiggnwb4li6sd89ajwhy68v7h7-python3.14-kopf-1.45.1-dist \
  /nix/store/zimw0k232anb0w034yqrgk9a29rijjps-python3.14-meshcat-0.3.2 \
  /nix/store/s59s9myyxgmp4fq2lpnyiqw24b8f3zdm-python3.14-twilio-9.12.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/7am36wnkv12xsx1j83nr082a5pni2y64-python3.13-twilio-9.12.0-dist \
  /nix/store/lrbhisp21yyfzmr7r76a34n5zrjbncmk-python3.13-pyngrok-9.1.0 \
  /nix/store/g8z85fxwbn5b0i8vpagalr4p80dsy5g7-python3.13-meshcat-0.3.2 \
  /nix/store/shaq0jl3n19ywcza3m8073a2mifkm21s-python3.13-pyngrok-9.1.0-dist \
  /nix/store/6260d2012zy0pvjs8p6gi6jv1l5590df-python3.14-twilio-9.12.0-dist \
  /nix/store/235326iqwryh58bbcwh90vg68m8px3dl-python3.14-meshcat-0.3.2-dist \
  /nix/store/kr0dwd1sfcscn3n8wwzj96xqrygayr4k-python3.14-pyngrok-9.1.0 \
  /nix/store/5n8k98nb0gw812pp1w28rlqnp6ysy5jp-python3.14-meshcat-0.3.2 \
  /nix/store/aav5q3ayx6qcnxp9qhaxr5dhmfwk3m0f-python3.14-twilio-9.12.0 \
  /nix/store/369c9dj66s68d8w460c4l0zprf3zbgfi-python3.14-pyngrok-9.1.0-dist \
  /nix/store/8wixwxcblhg9zl7aya9j9i32j8xchidc-python3.13-twilio-9.12.0 \
  /nix/store/wkrv031rxi54dkx4nfsjgd9inr5lpxvv-python3.13-meshcat-0.3.2-dist
```
---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- python313Packages.meshcat
- python313Packages.pyngrok
- python313Packages.kopf
- python313Packages.twilio
- python314Packages.meshcat
- python314Packages.pyngrok
- python314Packages.kopf
- python314Packages.twilio
- tests.home-assistant-components.twilio
- authentik

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

- python313Packages.meshcat
- python313Packages.pyngrok
- python313Packages.kopf
- python313Packages.twilio
- python314Packages.meshcat
- python314Packages.pyngrok
- python314Packages.kopf
- python314Packages.twilio
- tests.home-assistant-components.twilio
- authentik

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.kopf
- python314Packages.kopf
:white_check_mark: 6 packages built:

- python313Packages.meshcat
- python313Packages.pyngrok
- python313Packages.twilio
- python314Packages.meshcat
- python314Packages.pyngrok
- python314Packages.twilio
