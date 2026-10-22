From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rpy2-rinterface: 3.6.6 -> 3.6.7
Date: Thu, 22 Oct 2026 11:42:41 +0000
Message-ID: <565754.c6339887280@nixpkgs.nixlore.dev>
In-Reply-To: <565754@nixpkgs.nixlore.dev>
References: <565754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565754#issuecomment-6339887280
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565754`
Commit: [`e4a1ace639a3a4756a64fa3e17bbdac847fc98d1`](https://github.com/NixOS/nixpkgs/commit/e4a1ace639a3a4756a64fa3e17bbdac847fc98d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4a1ace639a3a4756a64fa3e17bbdac847fc98d1..pull/565754/head))
Merge: [`f0a8b7a8cc67eba7bf8285f394ccf5d5d09c6eaa`](https://github.com/NixOS/nixpkgs/commit/f0a8b7a8cc67eba7bf8285f394ccf5d5d09c6eaa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39752771512/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yvq8lbhv17y0pi1l6dv5w63bbdv98z09-python3.13-rpy2-3.6.7-dist \
  /nix/store/wf266d0vs5p7m0rxikigk4ci34d4h2n9-python3.13-rpy2-3.6.7 \
  /nix/store/2rqlb8c5dx04ml8fhxwsib9qx3gkjgxf-python3.13-otter-grader-7.0.0-dist \
  /nix/store/d0lvkyagv123y4d3n1zsrzbxl0kxqirj-python3.13-otter-grader-7.0.0 \
  /nix/store/4ss7vsmxbg1b4zq45z072zmqf715bdka-pyspread-2.4.5-dist \
  /nix/store/8pi4vw51k9qn72hkn0p1lqyacby1ccvp-sage-10.9 \
  /nix/store/qwvzjkfd2f450aivqmqfj0b7id2fwm1f-python3.14-rpy2-3.6.7 \
  /nix/store/d21wxya7fr0as9ymw38hxy22ff37zidx-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/8k4ifr9r9py0nh4r815rwyxag31h0dz7-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/grvp589lg3g24188jrfr6byfwxbnm5xx-python3.14-rpy2-3.6.7-dist \
  /nix/store/zzngcn0wcxng0w6sv6kbqk81k08f103b-pyspread-2.4.5 \
  /nix/store/8sv2lv8igyvwb5nrbw62xvq0m4v679nd-sage-10.9 \
  /nix/store/53lczh2x7hxn7hl3cans0vjrs0cnf7cy-python3.13-rpy2-rinterface-3.6.7 \
  /nix/store/qlkslljnd184w61zn3mr97qxd8wh5p49-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/ck3phg4bicdw864dm6qc9a7klnqbcjdy-python3.14-otter-grader-7.0.0-dist \
  /nix/store/fpbf8ijm7cx9z7jfw30bdcqilf11lby1-python3.14-otter-grader-7.0.0 \
  /nix/store/8n807855isbbdd8m6mk8aqg5h0nl45w5-python3.14-rpy2-rinterface-3.6.7 \
  /nix/store/c1zhwqbh40c4w7ihfczz8sqc1i89f3x1-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/dq9nalccd93fbhifi9ykx44r873b636l-python3.13-rpy2-rinterface-3.6.7-dist \
  /nix/store/is61zaxzh548rs7n3b32i9kaabx1scgy-python3.14-rpy2-rinterface-3.6.7-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/316ajrk5xx9acqinj5944dbfqnmdm4sy-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/d7snj0rr8x65clc4218g2z82m5igwqjx-python3.13-otter-grader-7.0.0 \
  /nix/store/gr5r23lqpl8nx38hv6vmg61d27rk9plm-python3.13-rpy2-3.6.7-dist \
  /nix/store/w5gfla87lkjsdi5kf6j5dhvk09a18gim-python3.14-rpy2-3.6.7 \
  /nix/store/g9l1nlsfhffbx0ynhqfddxljby9vqg0y-python3.14-otter-grader-7.0.0 \
  /nix/store/dzk0r6jaqmwv4phys85c66nsdvbjx7pp-python3.14-otter-grader-7.0.0-dist \
  /nix/store/3m2dffdprnq06a6imrbfvy409ayw92c0-python3.14-rpy2-3.6.7-dist \
  /nix/store/j69b1isl18rq6frlxjh69y69j5gbs4sv-pyspread-2.4.5 \
  /nix/store/vj8hrbmyz2rr52h7k2fiq7z6lr08s4qv-python3.13-rpy2-3.6.7 \
  /nix/store/ilkrc4h9n78x68rhxvv03icr40vkmc2s-python3.13-rpy2-rinterface-3.6.7 \
  /nix/store/gmmwny2nj4k9ygzgzyfrsv00wzsl1qb6-python3.14-rpy2-rinterface-3.6.7-dist \
  /nix/store/qm3c2iyzlcqn8wxjh0cgv9q13flx30mn-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/p3ysq4kjxbwk5kyxi3y296iypmj2l0vd-pyspread-2.4.5-dist \
  /nix/store/ggmyz0c2bwnawwgf2l1z6w4669mx5qi3-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/jh8v5mf7fdfzq0myxxx5pgqi0blg447q-python3.13-rpy2-rinterface-3.6.7-dist \
  /nix/store/c9djpf7y2i2c3gdgzdgpa23ncsw3jlhl-python3.14-rpy2-rinterface-3.6.7 \
  /nix/store/8x69mrfvfgdy1vyqnrqp0qjdxas5ifir-python3.13-otter-grader-7.0.0-dist \
  /nix/store/q4v2awbvxc2fjawmw3f6b18p61mx7q5h-python3.14-rpy2-robjects-3.6.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cffn96vwg0s3gvldqygizs6z19iygjr6-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/5r6173vlx0r3dp17fnawpnzxlgrhml7a-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/m3kxk7v2byh8jk0f2fr075n22xys5pzz-python3.14-rpy2-3.6.7 \
  /nix/store/a2827fx3h8xvdlf65n4x276sbc97ya1m-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/aak88hxvy0p6y5c3n1p4w35rm4jwc9zj-python3.13-rpy2-3.6.7-dist \
  /nix/store/py1z2xb8qjhfc3ypi5pmilfh3dcd53xg-python3.13-otter-grader-7.0.0 \
  /nix/store/aj7i8f97nqfxr0cc8dvbh4gh34fg944i-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/05azxy88f49qqy33b6vnb69kj9hwnaqm-python3.14-otter-grader-7.0.0-dist \
  /nix/store/1vf1s7rcwsaqlffnx63p1v692nqlr6j8-python3.13-otter-grader-7.0.0-dist \
  /nix/store/p145z7c5bp42134pwaw4bggy8qwg16w7-python3.13-rpy2-rinterface-3.6.7-dist \
  /nix/store/rfl3cphzj09vmivalsy9jjsw7543yz7n-python3.13-rpy2-rinterface-3.6.7 \
  /nix/store/0banhbc497c5r9wn92zz3na2gxjzp0ap-python3.14-rpy2-3.6.7-dist \
  /nix/store/xbjnb4ly143yf4dxwc7qjfjzxys22a9w-python3.14-rpy2-rinterface-3.6.7-dist \
  /nix/store/cc6992x0hx3yd5hsvjl4kcfhpbhmw9s9-python3.14-rpy2-rinterface-3.6.7 \
  /nix/store/mjiyva22fk0gfn0zy9nz5srnmg62nmsh-python3.13-rpy2-3.6.7 \
  /nix/store/2k4n0nvkhl9zw0fi63x7h8y4mip7w11b-python3.14-otter-grader-7.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.otter-grader
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- pyspread
- python313Packages.otter-grader
- sage
- sageWithDoc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 9 packages built:

- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.otter-grader
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- python313Packages.otter-grader
- pyspread

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 8 packages built:

- python313Packages.otter-grader
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.otter-grader
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
