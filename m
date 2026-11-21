From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tork: 0.5.0 -> 0.5.1
Date: Sat, 21 Nov 2026 23:50:38 +0000
Message-ID: <591072.c7071140817@nixpkgs.nixlore.dev>
In-Reply-To: <591072@nixpkgs.nixlore.dev>
References: <591072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591072#issuecomment-7071140817
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591072`
Commit: [`b7ca24263b61832ec65ca328d7b9f6d0d4bd56ee`](https://github.com/NixOS/nixpkgs/commit/b7ca24263b61832ec65ca328d7b9f6d0d4bd56ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7ca24263b61832ec65ca328d7b9f6d0d4bd56ee..pull/591072/head))
Merge: [`d0d4332dc82c44708ed9d320eec4ab6e3db61040`](https://github.com/NixOS/nixpkgs/commit/d0d4332dc82c44708ed9d320eec4ab6e3db61040)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44962890003/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhhydczy1wsjaamxdlaz4i57bigw9v26-tork-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4sg989p93kfdvi0badghlfycdizdbs03-tork-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9dkf341akz1992qrg2vkq9zzn8isrd5w-tork-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tork

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tork

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tork
