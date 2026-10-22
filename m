From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k6: 2.2.0 -> 2.3.0
Date: Thu, 22 Oct 2026 10:58:52 +0000
Message-ID: <565638.c6339090203@nixpkgs.nixlore.dev>
In-Reply-To: <565638@nixpkgs.nixlore.dev>
References: <565638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565638#issuecomment-6339090203
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565638`
Commit: [`0ed0f87b866cd65aab5886f6ccd5b9420735482c`](https://github.com/NixOS/nixpkgs/commit/0ed0f87b866cd65aab5886f6ccd5b9420735482c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ed0f87b866cd65aab5886f6ccd5b9420735482c..pull/565638/head))
Merge: [`d40d7a55a567fc851e3c83d20da82c458dfd09bf`](https://github.com/NixOS/nixpkgs/commit/d40d7a55a567fc851e3c83d20da82c458dfd09bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39764673579/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lflccyrbv7hzjqppjr2a0njr2xam93d4-k6-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8s683sg9plg7jc8401cw7jb5akwdbxl3-k6-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lzymxn7vbs2191iyrnrznyzsp9yg769h-k6-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k6

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- k6

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- k6
