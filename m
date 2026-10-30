From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtawesome: 1.4.1 -> 1.4.2
Date: Fri, 30 Oct 2026 18:28:02 +0000
Message-ID: <509528.c6530464814@nixpkgs.nixlore.dev>
In-Reply-To: <509528@nixpkgs.nixlore.dev>
References: <509528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509528#issuecomment-6530464814
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 509528 --eval local`
Commit: [`be0578448762c93a7b20d45c2f997bba4a2c811b`](https://github.com/NixOS/nixpkgs/commit/be0578448762c93a7b20d45c2f997bba4a2c811b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be0578448762c93a7b20d45c2f997bba4a2c811b..pull/509528/head))
Merge: [`717d8e9c1a5f0e4e4c1ebe995e190f9282c62430`](https://github.com/NixOS/nixpkgs/commit/717d8e9c1a5f0e4e4c1ebe995e190f9282c62430)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41096517933/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/48paszmjsw86fp9p1xywxjhwa19akr3i-python3.14-qtawesome-1.4.2 \
  /nix/store/6czsniabn95pdrmvm0vdm9pn03zhsc1q-python3.14-spyder-6.1.6 \
  /nix/store/rvzrlb0f9865rpnlipbi4qn71wpvp0mm-rare-1.12.0.237 \
  /nix/store/6y7hchpmcmy2v4y8xd2585za5c7vfvj6-rare-1.12.0.237-dist \
  /nix/store/rq9wn3zljbcb1vgy3s1y0jf6f0w5zx0s-angr-management-10.0.4 \
  /nix/store/sw0jizj2xyhggr18vvy07vabs7x4ijq7-python3.13-qtawesome-1.4.2-dist \
  /nix/store/7ia84znil1bpifq4afg7q7cwfg36xl4a-python3.13-spyder-6.1.6 \
  /nix/store/cm8liqri10hyhh3wjjypvr7addrwg7mp-angr-management-10.0.4-dist \
  /nix/store/xvfms0lyiimilvvxq9ah2ajmxyrcdh3n-python3.14-spyder-6.1.6 \
  /nix/store/zdqm7ls4jrkjwhyg5swnvjc0lb7gl0kp-python3.13-spyder-6.1.6-dist \
  /nix/store/ypxxdr289y98gw92dr75lqvzb41f9fdl-python3.14-spyder-6.1.6-dist \
  /nix/store/klhfjhmkdwnzgy5z3fk7q7c514nsqiib-python3.14-qtawesome-1.4.2-dist \
  /nix/store/nbqhmhd4fwpc84p0l2jgfxw9ips8ski0-python3.14-spyder-6.1.6-dist \
  /nix/store/fj4d66c0kzxv3a8nr2dmv76vg2dzhqlq-python3.13-qtawesome-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/12vrcg3rjslzf73w79bsf51c7mq36q82-python3.13-qtawesome-1.4.2 \
  /nix/store/l5z1jlzdy6ddv25z8351faz8lbz6mw41-rare-1.12.0.237-dist \
  /nix/store/za830fgbr15lfjrz7f54dad6xv3a4767-angr-management-10.0.4-dist \
  /nix/store/rxqrlmdan5x765r0yiphpqj57sd2pbdz-python3.14-spyder-6.1.6 \
  /nix/store/syrlmi110nd3f7hpxdjmbkaqqrgjkbd1-rare-1.12.0.237 \
  /nix/store/vz3j818bniyv0vbsd0i1arf9yh8i7666-angr-management-10.0.4 \
  /nix/store/giv6zlxgaakdlsix274msy7390fvihhx-python3.14-qtawesome-1.4.2 \
  /nix/store/k5h04aad037al3jygr8q86ym78x667q7-python3.13-spyder-6.1.6-dist \
  /nix/store/bjm3j72bh01lp5r0camjdavcr5w7m873-python3.14-spyder-6.1.6-dist \
  /nix/store/4l6fbnc4xr34cprvksmcgkiwiajqpk2a-python3.13-spyder-6.1.6 \
  /nix/store/bzn530p8rzaqmjqn89lk4pdymva3d807-python3.14-spyder-6.1.6-dist \
  /nix/store/4y52732gnci2ys75y155qansk6ylzz67-python3.13-qtawesome-1.4.2-dist \
  /nix/store/h9vzvl2xbjnxmc0bh0qrg3i3siwqvd8l-python3.14-spyder-6.1.6 \
  /nix/store/bi49kglbadsk2gj0hq6x7nllqa5n1lmz-python3.14-qtawesome-1.4.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- angr-management
- python313Packages.qtawesome
- python314Packages.qtawesome
- rare
- python313Packages.spyder
- spyder
- python314Packages.spyder

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.qtawesome
- python314Packages.qtawesome
- angr-management
- rare
- python314Packages.spyder
- python313Packages.spyder
- spyder
