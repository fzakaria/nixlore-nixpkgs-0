From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.5.1 -> 6.5.2
Date: Tue, 25 Aug 2026 16:03:01 +0000
Message-ID: <556437.c5413179623@nixpkgs.nixlore.dev>
In-Reply-To: <556437@nixpkgs.nixlore.dev>
References: <556437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556437#issuecomment-5413179623
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 556437`
Commit: [`9ee9a414e40b792bc35d3710e0066473ec26fca4`](https://github.com/NixOS/nixpkgs/commit/9ee9a414e40b792bc35d3710e0066473ec26fca4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ee9a414e40b792bc35d3710e0066473ec26fca4..pull/556437/head))
Merge: [`f87b5b0e0d112b93cbf21df61f70d2743344b90d`](https://github.com/NixOS/nixpkgs/commit/f87b5b0e0d112b93cbf21df61f70d2743344b90d)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/32866053468/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/bpln84s186yc55y5s7yfs7qvvyv4qnac-armitage-1.0-unstable-2022-12-05 \
  /nix/store/jfy6lcx9qsqwdx5apy7lv5aw7zy4yd4a-metasploit-framework-6.5.2 \
  /nix/store/0m1s6r9wm25mga4acrsdq440ha9k498p-social-engineer-toolkit-8.0.3 \
  /nix/store/fq72m4a6s81ff98fnmkz3vqdf2xc9swn-msfpc-1.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/8qk47x7pfzdvngrls37j9ynwmjhrlx9f-msfpc-1.4.5 \
  /nix/store/9hp1lpwrn5c2ynh0di2304gpnqvyl4kq-metasploit-framework-6.5.2 \
  /nix/store/3xl5kjmvzpfn0gk5m6wn8sd3dbywmp99-social-engineer-toolkit-8.0.3 \
  /nix/store/d7pm02z1n97vnpz9q8zb6rzdcqipas70-armitage-1.0-unstable-2022-12-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/36gnsb73gi8az0ymvfn1q9y97q4pjfpv-metasploit-framework-6.5.2 \
  /nix/store/4q1jngn2xqh12j6dh5193a1svfic8mgv-msfpc-1.4.5 \
  /nix/store/d6gg5zix7jf4b2j3qmwzh4wvnyrybarr-social-engineer-toolkit-8.0.3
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
