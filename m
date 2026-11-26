From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.5.11 -> 6.5.12
Date: Thu, 26 Nov 2026 06:33:30 +0000
Message-ID: <593455.c7184548629@nixpkgs.nixlore.dev>
In-Reply-To: <593455@nixpkgs.nixlore.dev>
References: <593455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593455#issuecomment-7184548629
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593455`
Commit: [`defb430f9032df68e592b444f41324bb34db48d7`](https://github.com/NixOS/nixpkgs/commit/defb430f9032df68e592b444f41324bb34db48d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/defb430f9032df68e592b444f41324bb34db48d7..pull/593455/head))
Merge: [`4e11c9701fad9f43f64a7d6574cef27fea474661`](https://github.com/NixOS/nixpkgs/commit/4e11c9701fad9f43f64a7d6574cef27fea474661)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/45768006142/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/hddlb3lckdw9a65flrj7jb1lxqpj3i6y-msfpc-1.4.5 \
  /nix/store/zvxbz83kc90dsig45r420pa4fdw4ka32-metasploit-framework-6.5.12 \
  /nix/store/8z5khwjn4jmf1gkj5a1db811jwh0l3ml-armitage-1.0-unstable-2022-12-05 \
  /nix/store/yjw4w2vvsjxklzx5c7b2g73jsmbrq2s3-social-engineer-toolkit-8.0.3 \
  /nix/store/5gr99ygg2j5506z772y5cji5hl1p3fwd-nmapautomator-0-unstable-2021-04-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ycywxfyar8f7iazb1wq37p7qzrp5qqjb-armitage-1.0-unstable-2022-12-05 \
  /nix/store/cch64zb1hb2rvid6f9rbyzwfvw9j5149-social-engineer-toolkit-8.0.3 \
  /nix/store/zn6b0dy81v8nvddkjk8mwxkk6ibpn9mb-metasploit-framework-6.5.12 \
  /nix/store/4vxmsmz46374pkq4faq8xpcia90zzf1v-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/b5xqpq59k47l53inia13rainhc9nza6x-msfpc-1.4.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/41zknaymp5552807ky1jxlz2b3rn8k7p-metasploit-framework-6.5.12 \
  /nix/store/ilp7aqliqwfg8f9axg3ddpjalxjia6ha-armitage-1.0-unstable-2022-12-05 \
  /nix/store/lr6blx90axyw0irp426qcih8jf2z63am-msfpc-1.4.5 \
  /nix/store/ybzqdb55mvggadrggxb4iic6qfja93ld-social-engineer-toolkit-8.0.3 \
  /nix/store/r623l8nhvz2ab2nj95lff5lkix3g73ph-nmapautomator-0-unstable-2021-04-10
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- metasploit
- nmapautomator
- msfpc
- armitage
- social-engineer-toolkit

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- metasploit
- msfpc
- nmapautomator
- armitage
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 5 packages built:

- armitage
- metasploit
- msfpc
- nmapautomator
- social-engineer-toolkit
