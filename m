From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule: 3.0.0 -> 3.0.1
Date: Thu, 25 Jun 2026 08:58:32 +0000
Message-ID: <535190.c4797523746@nixpkgs.nixlore.dev>
In-Reply-To: <535190@nixpkgs.nixlore.dev>
References: <535190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535190#issuecomment-4797523746
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535190`
Commit: [`eb17b04a11149c25c2bff7b55d271f6bbc72c239`](https://github.com/NixOS/nixpkgs/commit/eb17b04a11149c25c2bff7b55d271f6bbc72c239) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb17b04a11149c25c2bff7b55d271f6bbc72c239..pull/535190/head))
Merge: [`9da0759c80bf3ec7900f34c6974440dc9c60abd0`](https://github.com/NixOS/nixpkgs/commit/9da0759c80bf3ec7900f34c6974440dc9c60abd0)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/28157727293/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/0wchczxakslzyf98sbnpqk3ck7hrzkhi-amule-daemon-3.0.1 \
  /nix/store/zzb17mvl8amcnhp4ygb3k6qw5gmbk56v-amule-gui-3.0.1 \
  /nix/store/n0n99i3bszp5k4j9a82jfqj7p9j4b3gk-amule-cmd-3.0.1 \
  /nix/store/7a33jq0jg8jv68ai21ba0djrky8qz734-amule-3.0.1 \
  /nix/store/d6j9sb5sivr5cjmx3i6hjrky32f98l40-amule-web-3.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/k33zpkaqjbwxx8niaa5pqyj5cvk2rjg7-amule-daemon-3.0.1 \
  /nix/store/xb0hcf0lxzjccz0j0v68vx1i73ihid7d-amule-3.0.1 \
  /nix/store/a810hjid48pfx81wh13j3bl7m7g4p9w1-amule-web-3.0.1 \
  /nix/store/m9v3513yg8fd3az6fbamvv5vzwzwpy37-amule-cmd-3.0.1 \
  /nix/store/jh955sqx8myqcbrrmc19pgj4cdyqasqv-amule-gui-3.0.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/hmc5w3ihvxq4pvfks17hc638lyc779qr-amule-3.0.1 \
  /nix/store/5scr2k0jyq17si24sfrjz3jaq9fk1cvl-amule-daemon-3.0.1 \
  /nix/store/bln7rdin74pp75wfwv675z81ypym4lxw-amule-gui-3.0.1 \
  /nix/store/s4b3kpzf1xq7hjaivz3bkli2b7gl7smm-amule-cmd-3.0.1 \
  /nix/store/sqinp3nd2528rzkzbxj6ikfggx67bak9-amule-web-3.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/38ma94sajcz8z1ii6cri8vyp2p0b99gp-amule-web-3.0.1 \
  /nix/store/pdh80v6sfm7y1pqnsnmah2ham9dm2nrc-amule-cmd-3.0.1 \
  /nix/store/a9i7f8mrilfm2xg20ivsj4qlzzj69d07-amule-daemon-3.0.1 \
  /nix/store/4rwdc1y7p5hdnzak3d4n1l2db4f3wqj4-amule-gui-3.0.1 \
  /nix/store/bl1mad5vb65glrd35y7x98aibphgw0v1-amule-3.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- amule
- amule-cmd
- amule-daemon
- amule-gui
- amule-web

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- amule
- amule-cmd
- amule-daemon
- amule-gui
- amule-web

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- amule
- amule-cmd
- amule-daemon
- amule-gui
- amule-web

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- amule
- amule-cmd
- amule-daemon
- amule-gui
- amule-web
