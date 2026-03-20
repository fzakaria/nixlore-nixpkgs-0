From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: make it read /etc/whois.conf
Date: Fri, 20 Mar 2026 10:06:49 +0000
Message-ID: <501565.c4096983623@nixpkgs.nixlore.dev>
In-Reply-To: <501565@nixpkgs.nixlore.dev>
References: <501565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501565#issuecomment-4096983623
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501565`
Commit: [`052c4a65389d8d5f0809f8d2d09a8fe905654198`](https://github.com/NixOS/nixpkgs/commit/052c4a65389d8d5f0809f8d2d09a8fe905654198) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/052c4a65389d8d5f0809f8d2d09a8fe905654198..pull/501565/head))
Merge: [`45a3c506be3fc88b09fa0a0d6adeb5b4c13c83e8`](https://github.com/NixOS/nixpkgs/commit/45a3c506be3fc88b09fa0a0d6adeb5b4c13c83e8)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23337631388

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501565-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/2hr9w7h6nrgbg1nl6r4i4x9qjvkd4zml-asn-0.80.0 \
  /nix/store/9acqj03w6dcn1mjf6g0mjqijalbpdp11-firehol-3.1.8 \
  /nix/store/sqah1wbms9dx8scscbbhz9j9zwm3hhqx-librenms-26.2.0 \
  /nix/store/l3nj2jd8mzg70nbhc11zjb6w6f7vvk6x-whois-5.6.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501565-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hjs38y2nzgvh14lsfsf6s4vnsh3kwaw1-asn-0.80.0 \
  /nix/store/qs2ph0bhc7f4dw16myv19kvbxiqldkv2-firehol-3.1.8 \
  /nix/store/r3shjbppf6li80a0wql2dijy2fdvpf22-librenms-26.2.0 \
  /nix/store/ss12vhy1k5acs5m4240cc1ym72bdwdzy-whois-5.6.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501565-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/b953410x23qndvs11rfj9cwcz0f4fl18-asn-0.80.0 \
  /nix/store/lqhmda7zipcwf0lznrssg5ba4nncp9f6-whois-5.6.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501565-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/44zdjxdsnplmrvlk3fvrbz34y8ibbiz9-asn-0.80.0 \
  /nix/store/xj07vvgibjx959489bamqnb6cni2w3if-whois-5.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- asn
- firehol
- librenms
- whois

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- asn
- firehol
- librenms
- whois

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- asn
- whois

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- asn
- whois
