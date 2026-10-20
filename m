From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bin: init at 0.29.4
Date: Tue, 20 Oct 2026 07:01:34 +0000
Message-ID: <507119.c6285331227@nixpkgs.nixlore.dev>
In-Reply-To: <507119@nixpkgs.nixlore.dev>
References: <507119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507119#issuecomment-6285331227
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 507119`
Commit: [`5ab8e167bcc045da06c75eb4cdcb43c8ba03b901`](https://github.com/NixOS/nixpkgs/commit/5ab8e167bcc045da06c75eb4cdcb43c8ba03b901) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ab8e167bcc045da06c75eb4cdcb43c8ba03b901..pull/507119/head))
Merge: [`b91b0239dd4859fd1ec3f5bb79ba0cb0014273c1`](https://github.com/NixOS/nixpkgs/commit/b91b0239dd4859fd1ec3f5bb79ba0cb0014273c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39382246315/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xm2zzqr28k4dmh4b5n550i65mr0mcfqn-bin-0.29.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2c1fyz9azihfl6lq7dvqzp4gfwry4341-bin-0.29.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hsn2w8r7d7809jahcpyr677aln63ya8r-bin-0.29.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bin
