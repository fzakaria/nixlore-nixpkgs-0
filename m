From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-domain-list-community: 20261115005626 -> 20261125093047
Date: Fri, 27 Nov 2026 04:52:56 +0000
Message-ID: <593772.c7210170080@nixpkgs.nixlore.dev>
In-Reply-To: <593772@nixpkgs.nixlore.dev>
References: <593772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593772#issuecomment-7210170080
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593772`
Commit: [`ba2a493ad9fb1343b82016b1b9713c06cf501939`](https://github.com/NixOS/nixpkgs/commit/ba2a493ad9fb1343b82016b1b9713c06cf501939) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba2a493ad9fb1343b82016b1b9713c06cf501939..pull/593772/head))
Merge: [`017c39a24856c2005f59ef111bb1bc212256917b`](https://github.com/NixOS/nixpkgs/commit/017c39a24856c2005f59ef111bb1bc212256917b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45940537841/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6jy32aggrh1pid4gg37xrpypn9c052b0-v2raya-2.2.7.5 \
  /nix/store/jhyl2da6c10n7f4nz0wap20jjkqiir8d-sparkle-1.26.10 \
  /nix/store/z8jd2csy0b61w4n9mk0mn8ydawbq5i38-v2ray-domain-list-community-20261125093047 \
  /nix/store/2s5jsrfq5lsgv59fzizhmh6abnjvbcpm-v2ray-core-5.49.0 \
  /nix/store/6jz1i2ifh4zxhrn3w194kvcc0kcya4h4-stelliberty-2.0.36 \
  /nix/store/0zbkzfnsfa52fw5cj4npgcwbkq5xlsh8-sing-geosite-20261125093047 \
  /nix/store/l65y7ky7hbm7nwaxn852736h052i89pj-ivpn-service-3.16.1 \
  /nix/store/h7jqqic5s348y975fnjk6r16d9zf0vb2-clash-verge-rev-2.5.2 \
  /nix/store/xnh74s471lypgckpzhdvlr5pi96wpy1k-ivpn-ui-3.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2sds0xk1s32cjhffl6kgqzkq2f2f0zar-v2ray-domain-list-community-20261125093047 \
  /nix/store/v1phcrm74mlyh75r9a42rzy75ipg03zm-v2raya-2.2.7.5 \
  /nix/store/c4sz63czgqnizsx96d1yjnf8rr9cb2nr-clash-verge-rev-2.5.2 \
  /nix/store/08ls4jkvww2mmvybqwxslj0ga6d6d4b3-v2ray-core-5.49.0 \
  /nix/store/gjzhq18825lj83x18fi0f48yncdi2f0w-sparkle-1.26.10 \
  /nix/store/3bzw621alcrmjxl18drhkqdwggfcyjs7-stelliberty-2.0.36 \
  /nix/store/g1vkl3q834n7wv6zrvspln4al3i42492-ivpn-service-3.16.1 \
  /nix/store/5h9mnjiqmmlhkq0nl0lwr86n4hwxsr9x-sing-geosite-20261125093047
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46jv7g5b3d4bsgamrak3ck7n7q2mwqxh-v2ray-core-5.49.0 \
  /nix/store/h2p4nj3j8f9ia5yih903583g603q2mnf-v2ray-domain-list-community-20261125093047 \
  /nix/store/pcm484fim5q6p3kamqlw1rcmdvr01i7s-sparkle-1.26.10 \
  /nix/store/xhnhc78h06sf05rnzv1k66mp0xpd7bkw-sing-geosite-20261125093047
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- ivpn-service
- sing-geosite
- ivpn-ui
- sparkle
- v2ray
- v2ray-domain-list-community
- v2raya
- stelliberty
- clash-verge-rev

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- sing-geosite
- ivpn-service
- stelliberty
- v2ray
- v2ray-domain-list-community
- v2raya
- sparkle
- clash-verge-rev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- sing-geosite
- sparkle
- v2ray
- v2ray-domain-list-community
