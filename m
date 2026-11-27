From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] metasploit: fix CVE-2026-130336
Date: Fri, 27 Nov 2026 15:49:33 +0000
Message-ID: <594193.c7222527245@nixpkgs.nixlore.dev>
In-Reply-To: <594193@nixpkgs.nixlore.dev>
References: <594193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594193#issuecomment-7222527245
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594193`
Commit: [`ee4558379bd842fbe4b152ffc50c8eea57e4249b`](https://github.com/NixOS/nixpkgs/commit/ee4558379bd842fbe4b152ffc50c8eea57e4249b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee4558379bd842fbe4b152ffc50c8eea57e4249b..pull/594193/head))
Merge: [`8920b0ac633e3adad9347e58a7e5be914239b4b8`](https://github.com/NixOS/nixpkgs/commit/8920b0ac633e3adad9347e58a7e5be914239b4b8)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/46026354575/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/rz5v1g4rs7qpbb959x9w7yhvd6sf81ba-msfpc-1.4.5 \
  /nix/store/iaj9y6kiahz3zhvj2c70zgk3n2vvvw21-metasploit-framework-6.4.131 \
  /nix/store/kgi232fr9wqvgml8khk6q0ds5qsy2zc3-armitage-unstable-2022-12-05 \
  /nix/store/6zq9gxrxci8zfyz8d9d94nrxamrppjsb-social-engineer-toolkit-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/1a57y51d0bz3hz6lqsmghw7k93vi86sl-social-engineer-toolkit-8.0.3 \
  /nix/store/b502f0bz2vvxs40d6vdx26siilhgcixc-msfpc-1.4.5 \
  /nix/store/rcclqdizg9r30jh89kzyifgr22hviz84-metasploit-framework-6.4.131 \
  /nix/store/22h9c6gl03shzywiwwhp30qjh4cb40bn-armitage-unstable-2022-12-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/w8n3glb46gqlvwgy5s0mz5yfy6w2wcrj-metasploit-framework-6.4.131 \
  /nix/store/x62m9x9jg0qxhmj7izpjrk19zly5y3i5-armitage-unstable-2022-12-05 \
  /nix/store/zjjksqm43c6jdhbrfxjmkck0s07p4pza-msfpc-1.4.5 \
  /nix/store/ck10lw8glbxhfrwkyz2vss4664q95a3r-social-engineer-toolkit-8.0.3
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- metasploit
- msfpc
- armitage
- social-engineer-toolkit

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- metasploit
- msfpc
- armitage
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit
