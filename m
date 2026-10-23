From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydash: 8.0.6 -> 8.1.0
Date: Fri, 23 Oct 2026 00:50:25 +0000
Message-ID: <561321.c6354698565@nixpkgs.nixlore.dev>
In-Reply-To: <561321@nixpkgs.nixlore.dev>
References: <561321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561321#issuecomment-6354698565
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561321`
Commit: [`96d1cff9562654c52201ba48046de5508dc3501b`](https://github.com/NixOS/nixpkgs/commit/96d1cff9562654c52201ba48046de5508dc3501b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96d1cff9562654c52201ba48046de5508dc3501b..pull/561321/head))
Merge: [`828e69bad6fe036caf038ddcd3d7f0027d76b099`](https://github.com/NixOS/nixpkgs/commit/828e69bad6fe036caf038ddcd3d7f0027d76b099)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39874729279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lk99vg8c4haqn5jvpg3rbml5q8imvcd1-cfripper-1.22.0 \
  /nix/store/9x1awyg4ls2s46giz6awv8l4nbxhm9wa-cfripper-1.22.0-dist \
  /nix/store/40cqrzkdjcr169wns85cdmsjfk9k2811-python3.14-pydash-8.1.0 \
  /nix/store/l4xda7v6brv4rm9agqpw6rxhcqw0f8lv-python3.14-okta-3.4.4-dist \
  /nix/store/lj6icvp3xjzc29qsd031v49g3fcbhs1k-python3.13-pydash-8.1.0-dist \
  /nix/store/126mph7qdlr85m8q17wqaqvicjyg30zi-python3.13-pydash-8.1.0 \
  /nix/store/z1w9j65v2s39579327479lix1cspjjlv-prowler-5.45.0 \
  /nix/store/h3vvhkmh1m5x7lcqk22wpyhd3cxak9f7-prowler-5.45.0-dist \
  /nix/store/jxnjw6fh5r2i2ihmd4qwhyj0nkvfmlx3-romm-5.2.0 \
  /nix/store/yc2a6malgfgi0hrllkrgabwyvj9hmp9z-python3.13-okta-3.4.4-dist \
  /nix/store/pp586sgdc39rs5hvhw5n4brwsdfbr55v-python3.13-okta-3.4.4 \
  /nix/store/1yb480yfjqgagrilndz0f3795hmw9ygj-python3.14-okta-3.4.4 \
  /nix/store/g9nbx70cngagyxyfhzbfi2zmlsj9vc7r-python3.14-pydash-8.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03w2wmaiib0wx2lplwm1bhszkn8afz14-python3.13-pydash-8.1.0 \
  /nix/store/mw37a64k884kxxrmm8xs5vflq0rcy648-python3.13-okta-3.4.4 \
  /nix/store/47mz547vfhcwcgnsmnl4cci3wka9zq46-python3.13-pydash-8.1.0-dist \
  /nix/store/qp6la24xkjf8cj271wj3013xkqxzwlr1-python3.13-okta-3.4.4-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- azure-cli-extensions.arcdata
- gimme-aws-creds

  :white_check_mark: 7 packages built:

- python313Packages.okta
- python313Packages.pydash
- python314Packages.okta
- python314Packages.pydash
- cfripper
- romm
- prowler

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- gimme-aws-creds
- azure-cli-extensions.arcdata
- cfripper
- python314Packages.okta
- python314Packages.pydash
- romm
- prowler

  :white_check_mark: 2 packages built:

- python313Packages.pydash
- python313Packages.okta

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- azure-cli-extensions.arcdata
- cfripper
- gimme-aws-creds
- prowler
- python313Packages.okta
- python313Packages.pydash
- python314Packages.okta
- python314Packages.pydash
