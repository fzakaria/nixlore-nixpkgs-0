From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-phonenumber-field: 8.5.0 -> 9.0.0
Date: Tue, 03 Nov 2026 10:12:50 +0000
Message-ID: <581369.c6600870274@nixpkgs.nixlore.dev>
In-Reply-To: <581369@nixpkgs.nixlore.dev>
References: <581369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581369#issuecomment-6600870274
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581369`
Commit: [`e41a4acc6cf96e3be9c669e7e066af7a10844cda`](https://github.com/NixOS/nixpkgs/commit/e41a4acc6cf96e3be9c669e7e066af7a10844cda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e41a4acc6cf96e3be9c669e7e066af7a10844cda..pull/581369/head))
Merge: [`320592356b58b35c143dc1d0c35f43e2d42f28d9`](https://github.com/NixOS/nixpkgs/commit/320592356b58b35c143dc1d0c35f43e2d42f28d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41615294517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m25vx5yv7gqf65z6nnp084chp24riaki-python3.13-django-two-factor-auth-1.18.1 \
  /nix/store/cfa0ajs3bl7134mnf2qwndnbxzh69d6i-python3.14-django-payments-4.1.0 \
  /nix/store/4zvkwdmz7l6s2s3zyaxr95qr3vnkk75s-pretix-2026.9.0 \
  /nix/store/4wmbnwzkvazb4jby39mf62afyqsrh86i-python3.13-django-phonenumber-field-9.0.0 \
  /nix/store/ji70drnn3lc400wsnhv7inpgqxv11w1d-python3.14-django-phonenumber-field-9.0.0 \
  /nix/store/w87mpnsvizw6w1m7sg42sf0p4qrnaivb-python3.13-django-phonenumber-field-9.0.0-dist \
  /nix/store/ggikj6dkhbnvxn839591z9if54dwm5s6-python3.13-django-payments-4.1.0 \
  /nix/store/n66wg5f5lx0dgb8nwjw9yvlka3l0hhg5-python3.13-django-two-factor-auth-1.18.1-dist \
  /nix/store/24wva3daxghax7hfwlavpglnm2pnnfkc-pretix-2026.9.0-dist \
  /nix/store/2d6pakg5b508ayvpg7f0wiphwg59gvd2-python3.13-django-payments-4.1.0-dist \
  /nix/store/gmb5sa1c1mkaxbrz4wqnvcgm43sgilsd-python3.14-django-payments-4.1.0-dist \
  /nix/store/4z86flki0lvqjsl5kz2gk9z2n7hzaa23-python3.14-django-two-factor-auth-1.18.1 \
  /nix/store/9m7giq4b1pndp39pp8wcrqy061bg9i29-python3.14-django-phonenumber-field-9.0.0-dist \
  /nix/store/y9rdjbsgaqs6ncgjwcq4nlxwswd5a7ds-python3.14-django-two-factor-auth-1.18.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0lrgghpz0q5yxxzzldsl37wydmbz0gj0-python3.14-django-payments-4.1.0-dist \
  /nix/store/xhk46czf3hx6adwlwm10y47f7zxpzf9m-python3.13-django-phonenumber-field-9.0.0 \
  /nix/store/4vdf4s838vhdnpjw3j5nmb4m2zqcjikr-python3.14-django-two-factor-auth-1.18.1 \
  /nix/store/df7618iarrb2klh6ynw3wzhs2h49apca-pretix-2026.9.0-dist \
  /nix/store/jx3ml5nsi1k2yjlk7wnsn4w48hswpjnc-python3.13-django-two-factor-auth-1.18.1 \
  /nix/store/kkyyj63w29rd37hvdkmm3jafsrsv3f3a-python3.13-django-two-factor-auth-1.18.1-dist \
  /nix/store/njvm8ynxy6jq14mng4zanrlh9fzhmx8v-python3.13-django-phonenumber-field-9.0.0-dist \
  /nix/store/f3li3px1rs87xj973d1szjnm8mmflh96-python3.14-django-phonenumber-field-9.0.0 \
  /nix/store/smngws97f7b5rp42r7gg3pxwbfdy57zc-python3.13-django-payments-4.1.0 \
  /nix/store/7px9f9wsxgr34vgnz5pp0hfc3i7vvc65-python3.14-django-phonenumber-field-9.0.0-dist \
  /nix/store/6bk9n9ws2dm233p8k8al3x7ksnw13p2j-python3.14-django-payments-4.1.0 \
  /nix/store/f9qa7zrrajb68fai5sakzkzzq7bm7sk3-python3.13-django-payments-4.1.0-dist \
  /nix/store/jb8cgzcis2xxs3y9142wlfxlz5raw18s-pretix-2026.9.0 \
  /nix/store/vxy3hl8kadvb3z9lcq8qc2cjrhlxk6fb-python3.14-django-two-factor-auth-1.18.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/law5b28kzkwgf0lpmv31h7lnbinkvf93-python3.13-django-two-factor-auth-1.18.1-dist \
  /nix/store/260mzgm6sjrd3r6883mk4avq41a268yd-python3.13-django-payments-4.1.0-dist \
  /nix/store/bddrn3xl50l0z0cvsbiyjcwp5mwgbkaq-python3.13-django-payments-4.1.0 \
  /nix/store/gic22m0kzkkswg45aiiqsfdksn6891d5-python3.14-django-phonenumber-field-9.0.0-dist \
  /nix/store/3kw3bgma3gg7bjr1gd9iwh0bic4vqqw6-python3.13-django-two-factor-auth-1.18.1 \
  /nix/store/f406212l5ihq3sclp2ijalwmya2scn3d-python3.14-django-two-factor-auth-1.18.1-dist \
  /nix/store/wbaay68k0j368wdzinsmsfnchg2csy15-python3.13-django-phonenumber-field-9.0.0 \
  /nix/store/q0zfjahn4n5fal5imlrnwqpdbqrjagj2-python3.14-django-two-factor-auth-1.18.1 \
  /nix/store/xqzkdq0bk50zsgzmbmy8igm74kc0f4mx-python3.14-django-payments-4.1.0-dist \
  /nix/store/z8w398f5hs3s4ryp9m771bi948rd2alr-python3.14-django-payments-4.1.0 \
  /nix/store/y34wsnb66q51lpihnb1wavyx7n7wazlk-python3.14-django-phonenumber-field-9.0.0 \
  /nix/store/af6d8by04hjmhfyss0pky89np3ymy7iz-python3.13-django-phonenumber-field-9.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.django-phonenumber-field
- python313Packages.django-payments
- python313Packages.django-two-factor-auth
- python314Packages.django-phonenumber-field
- python314Packages.django-payments
- python314Packages.django-two-factor-auth
- pretix

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.django-phonenumber-field
- python313Packages.django-payments
- python313Packages.django-two-factor-auth
- python314Packages.django-phonenumber-field
- python314Packages.django-payments
- python314Packages.django-two-factor-auth
- pretix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-two-factor-auth
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-two-factor-auth
