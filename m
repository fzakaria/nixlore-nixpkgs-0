From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.4.2 -> 3.4.3
Date: Thu, 22 Oct 2026 20:12:02 +0000
Message-ID: <562055.c6350270835@nixpkgs.nixlore.dev>
In-Reply-To: <562055@nixpkgs.nixlore.dev>
References: <562055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562055#issuecomment-6350270835
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562055`
Commit: [`62b56ee4d6b7260e2ddf8b6d6104c218c8931253`](https://github.com/NixOS/nixpkgs/commit/62b56ee4d6b7260e2ddf8b6d6104c218c8931253) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62b56ee4d6b7260e2ddf8b6d6104c218c8931253..pull/562055/head))
Merge: [`8e1ee25387a50e17677c1c75673cd563029189df`](https://github.com/NixOS/nixpkgs/commit/8e1ee25387a50e17677c1c75673cd563029189df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39842356100/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zlgn22dy6sv8qmjzgrnx4nm8y6383nzx-calamares-3.4.3 \
  /nix/store/gx6hcwmvig2rwza216rv31abzkfk1qj3-calamares-3.4.3-debug \
  /nix/store/ssf1zsc0fdp6ljsklsf0s8wsvn8lj9j4-calamares-3.4.3 \
  /nix/store/4snd35ly86m2pksbvwwj9l9hq83f3zap-calamares-3.4.3-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pawwig95q3dis8y1dmr2h0g1nf4hfnyy-calamares-3.4.3 \
  /nix/store/zcshfqd5f0z5wls22fjfsv8jm691230h-calamares-3.4.3-debug \
  /nix/store/02p7mz8sxq7khirah8css9a9sif61r96-calamares-3.4.3-debug \
  /nix/store/mr6q996mgi50d5zkpb1w8f0kwi6qf6p8-calamares-3.4.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- calamares
- calamares-nixos

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- calamares
- calamares-nixos

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
