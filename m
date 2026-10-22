From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtabmap: 0.23.8 -> 0.24.2
Date: Thu, 22 Oct 2026 06:29:07 +0000
Message-ID: <569233.c6334334799@nixpkgs.nixlore.dev>
In-Reply-To: <569233@nixpkgs.nixlore.dev>
References: <569233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569233#issuecomment-6334334799
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569233`
Commit: [`d7c3f2223b4971df0eeaba0577e6df5b6499baf7`](https://github.com/NixOS/nixpkgs/commit/d7c3f2223b4971df0eeaba0577e6df5b6499baf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7c3f2223b4971df0eeaba0577e6df5b6499baf7..pull/569233/head))
Merge: [`e1cc60f78a8fb928c212eda628cdc845509d92e7`](https://github.com/NixOS/nixpkgs/commit/e1cc60f78a8fb928c212eda628cdc845509d92e7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39614394609/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l66rzsbd9p4dw0yn2x5cadjjqd0hdwx4-rtabmap-0.23.13-rolling \
  /nix/store/an6bidxwzzglaj3pkxjj109n55vrn1rq-rtabmap-0.23.13-rolling-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xd7nq2vapkyma1gdfyx97wqari94f9bi-rtabmap-0.23.13-rolling \
  /nix/store/wq41hc8jwdchr3g8yiy6swv0zzyxdc4q-rtabmap-0.23.13-rolling-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rtabmap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rtabmap

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
