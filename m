From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yalexs-ble: 7.2.2 -> 10.0.0
Date: Tue, 03 Nov 2026 05:24:37 +0000
Message-ID: <582401.c6596176411@nixpkgs.nixlore.dev>
In-Reply-To: <582401@nixpkgs.nixlore.dev>
References: <582401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582401#issuecomment-6596176411
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582401`
Commit: [`5eb98eb6cbe768d253de4bf3df98f6fe449c33fa`](https://github.com/NixOS/nixpkgs/commit/5eb98eb6cbe768d253de4bf3df98f6fe449c33fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5eb98eb6cbe768d253de4bf3df98f6fe449c33fa..pull/582401/head))
Merge: [`527684a7b00785c957e0d28678f53455ba58cf2b`](https://github.com/NixOS/nixpkgs/commit/527684a7b00785c957e0d28678f53455ba58cf2b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41582751051/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ak3896zdxz6p44j33fsw769b4n3rvm3-python3.13-yalexs-ble-10.0.0 \
  /nix/store/y5sq2hrw6617jsypnynvgbnsajffpml2-python3.14-yalexs-ble-10.0.0-dist \
  /nix/store/j27pqabhb95xg26lp8fm58jyjhxpsc6i-homeassistant-test-yalexs_ble-2026.10.4 \
  /nix/store/xpllamgw7qwc7771n34dqxcsmkdlpj4b-homeassistant-test-yale-2026.10.4 \
  /nix/store/mdrsp8b5q62pgaqrmx3kvlvr9jxmhfsm-homeassistant-test-august-2026.10.4 \
  /nix/store/ap68cz8q6a74knvq4r553rwcmck4j3ly-python3.14-yalexs-ble-10.0.0 \
  /nix/store/p65yfk8xjzj5izahk02igpjpyhjrf12b-python3.13-yalexs-ble-10.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ppv22x30bsl3gzwzhbwri6lsia23xbl-python3.14-yalexs-ble-10.0.0 \
  /nix/store/j4f2q328f151rlzm1h9b21z39gq6ii3f-homeassistant-test-yalexs_ble-2026.10.4 \
  /nix/store/193qmjfnawyxkm5vvfl4qvv899sjcq91-python3.14-yalexs-ble-10.0.0-dist \
  /nix/store/d12dy8diabrqp1pliyzkd44362cjrlqh-homeassistant-test-august-2026.10.4 \
  /nix/store/k92pfg4x17wd15n9p0bp88lr16s66jwk-python3.13-yalexs-ble-10.0.0-dist \
  /nix/store/6w58h8b1gzbjq66far083z3s5sz1lvq2-python3.13-yalexs-ble-10.0.0 \
  /nix/store/0dga9kc2kzimh44zrl3gz93s3h8wg57w-homeassistant-test-yale-2026.10.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wmxaj4fbvz299w6fynccq7inws1nh32v-python3.13-yalexs-ble-10.0.0 \
  /nix/store/78a7mifnymv1g0lirr1qbhb8qj0livyp-python3.14-yalexs-ble-10.0.0-dist \
  /nix/store/3jii0ri3f0i64747j0h50r5bwa96ync5-python3.13-yalexs-ble-10.0.0-dist \
  /nix/store/rd081gpzq9qxyhbjl829wnlsbqh4ddfw-python3.14-yalexs-ble-10.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.yalexs-ble
- python313Packages.yalexs-ble
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.august
- tests.home-assistant-components.yale

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.yalexs-ble
- python314Packages.yalexs-ble
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.august
- tests.home-assistant-components.yale

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.yalexs-ble
- python314Packages.yalexs-ble
