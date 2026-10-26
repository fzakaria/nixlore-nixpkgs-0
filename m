From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc: 1.30.9 -> 2.6.0
Date: Mon, 26 Oct 2026 04:25:34 +0000
Message-ID: <558661.c6408208561@nixpkgs.nixlore.dev>
In-Reply-To: <558661@nixpkgs.nixlore.dev>
References: <558661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558661#issuecomment-6408208561
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558661`
Commit: [`2549aa72693c022481df2fc164e93b4d5c722a3d`](https://github.com/NixOS/nixpkgs/commit/2549aa72693c022481df2fc164e93b4d5c722a3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2549aa72693c022481df2fc164e93b4d5c722a3d..pull/558661/head))
Merge: [`164d99f718a415e1ec8b7b8abf23bad31bf18ae9`](https://github.com/NixOS/nixpkgs/commit/164d99f718a415e1ec8b7b8abf23bad31bf18ae9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267185872/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1fc7hgcayb4cflqlhzqcz1sa3i220ysk-syslog-ng-4.12.0-man \
  /nix/store/k1nqbq1lzfp1apm7f6yq27hdqhl7x1f4-mongoc-2.5.7 \
  /nix/store/c4213whwqf9f9fl329cib483mfg175zn-rsyslog-8.2608.0 \
  /nix/store/559kv2q6x1ibi2a9cxdyr3a6wqrppnxp-collectd-5.12.0 \
  /nix/store/brzvgglwncz7sxhxmkh2p7bqyprbf5d7-open5gs-2.8.0 \
  /nix/store/a3g37rwg1vwzsv2zb206jrqbrh9cip42-syslog-ng-4.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4n7ka5mmc70z5bwqhng2nsdywx1k7zz7-rsyslog-8.2608.0 \
  /nix/store/iv4i5786zywzyx50yh6jfralp2c65y43-syslog-ng-4.12.0-man \
  /nix/store/7yfrzfp5v8b7y07ic63rgcms8dzzb0w2-mongoc-2.5.7 \
  /nix/store/an7vnsc3r11apzm4a82j0q455izxcg1f-collectd-5.12.0 \
  /nix/store/1d68adv7rr95asq5zm32g84lx39h90qq-open5gs-2.8.0 \
  /nix/store/fcsxd9n7zbnw7a4rcxbp50k541bdaq1g-syslog-ng-4.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dzwvw8fvd6azdqsrj4wimv29b8aandg6-mongoc-2.5.7 \
  /nix/store/hyfi9jb4gjqzy5knbln1n8sa64gz35x9-open5gs-2.8.0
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
- collectd
- syslogng
- rsyslog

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
