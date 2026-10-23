From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc: 1.30.9 -> 2.6.0
Date: Fri, 23 Oct 2026 03:44:34 +0000
Message-ID: <558661.c6356861780@nixpkgs.nixlore.dev>
In-Reply-To: <558661@nixpkgs.nixlore.dev>
References: <558661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558661#issuecomment-6356861780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558661`
Commit: [`318f145653ba71c922e43f643f652b205449519d`](https://github.com/NixOS/nixpkgs/commit/318f145653ba71c922e43f643f652b205449519d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/318f145653ba71c922e43f643f652b205449519d..pull/558661/head))
Merge: [`6bebdd7f3343ef19ae6fb9413ef4b83f5f912b21`](https://github.com/NixOS/nixpkgs/commit/6bebdd7f3343ef19ae6fb9413ef4b83f5f912b21)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39895117092/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6c5wwbb40lwgslic4kk0mwr74842fd4y-syslog-ng-4.12.0-man \
  /nix/store/iqbnb8qjlkabhrycp25lwm41ga76dwrc-mongoc-2.5.6 \
  /nix/store/w6v8xk63ydfa7v501mjar9fzp9k6my43-rsyslog-8.2608.0 \
  /nix/store/85gswdhqzwpw1s7fj4a2zi2lh2rxnhjn-collectd-5.12.0 \
  /nix/store/fdqjhbv6qmhq2g5v8pphvd7jzgkllhp1-open5gs-2.8.0 \
  /nix/store/9w98zyl0apcxlai0rgimwcqh288ymd80-syslog-ng-4.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sp1wbnkhc597hj6vjg6h698nasph8xaw-rsyslog-8.2608.0 \
  /nix/store/dligcb6nqxd993hs3icd3kfr675a020w-syslog-ng-4.12.0-man \
  /nix/store/y3w2w0704rxx0frvk8g3582547kk0r8s-mongoc-2.5.6 \
  /nix/store/lgn2vir43i88bd2hbdmw8422d1kcqkyc-collectd-5.12.0 \
  /nix/store/jak031b34wpm0navhb7i7fyapjlb7785-open5gs-2.8.0 \
  /nix/store/cy3g2vcbk3x2f2azrq9hks6kvhxkaxah-syslog-ng-4.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jbfsvl5r4w91cfn6424648rg2815y8fq-mongoc-2.5.6 \
  /nix/store/n7rbg61qzv7qynvxb3h9l4vba1hqi5in-open5gs-2.8.0
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- mongocxx
- libmongocrypt
- n8n
- polymake

  :white_check_mark: 5 packages built:

- mongoc
- open5gs
- rsyslog
- syslogng
- collectd

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- mongocxx
- libmongocrypt
- n8n
- polymake

  :white_check_mark: 5 packages built:

- mongoc
- open5gs
- collectd
- rsyslog
- syslogng

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- libmongocrypt
- mongocxx
- n8n

  :white_check_mark: 2 packages built:

- mongoc
- open5gs
