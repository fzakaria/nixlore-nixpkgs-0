From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.5.2 -> 6.5.3
Date: Sat, 05 Sep 2026 13:47:50 +0000
Message-ID: <560209.c5552242410@nixpkgs.nixlore.dev>
In-Reply-To: <560209@nixpkgs.nixlore.dev>
References: <560209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560209#issuecomment-5552242410
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 560209`
Commit: [`92a9d056b2c4959163986c983b4bc651a503a460`](https://github.com/NixOS/nixpkgs/commit/92a9d056b2c4959163986c983b4bc651a503a460) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92a9d056b2c4959163986c983b4bc651a503a460..pull/560209/head))
Merge: [`4ef187a433ad6e8cbae2d45c4820f02d83131e98`](https://github.com/NixOS/nixpkgs/commit/4ef187a433ad6e8cbae2d45c4820f02d83131e98)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/33969319700/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/6a27jc1nm8sxl1phig5403dfya8dr5vm-metasploit-framework-6.5.3 \
  /nix/store/915pclpz90n45zj0a7ffvr6dmgp7nzga-social-engineer-toolkit-8.0.3 \
  /nix/store/gjxffj6jv467vbw3qvisc90zy31gbc94-armitage-1.0-unstable-2022-12-05 \
  /nix/store/2q3v0aqyxbkkwl5qwfdp4kdmd45d50kd-msfpc-1.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/xmbw5k1a73dq6cjd31y7fhrmgszyj16m-msfpc-1.4.5 \
  /nix/store/nx1rnfq3c7hqf8s7wp33b2jad5s46nqy-armitage-1.0-unstable-2022-12-05 \
  /nix/store/qy34kx8abw9x9rd8kccja6mvam87cl4j-metasploit-framework-6.5.3 \
  /nix/store/csznxsd1g5kvgpqd69wbq9pxb8hv3xw8-social-engineer-toolkit-8.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ag0ivmmpi39lh9p5d4kgds4f6dq5vyy6-metasploit-framework-6.5.3 \
  /nix/store/yjh33rggkrpwqicdh03ka7312slfi9dn-msfpc-1.4.5 \
  /nix/store/miq51xywp6cn6m7qf86j6aw3kaca5ka5-social-engineer-toolkit-8.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit
