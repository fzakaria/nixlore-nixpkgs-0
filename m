From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.silero-vad: 6.2.1 -> 6.3
Date: Thu, 22 Oct 2026 06:10:10 +0000
Message-ID: <572282.c6334058741@nixpkgs.nixlore.dev>
In-Reply-To: <572282@nixpkgs.nixlore.dev>
References: <572282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572282#issuecomment-6334058741
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572282`
Commit: [`3aaf01213384cec2fefbc41d7e9ccc0e8d90e272`](https://github.com/NixOS/nixpkgs/commit/3aaf01213384cec2fefbc41d7e9ccc0e8d90e272) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3aaf01213384cec2fefbc41d7e9ccc0e8d90e272..pull/572282/head))
Merge: [`1dc854588093ff0b33d7fd10a6f1fad834494472`](https://github.com/NixOS/nixpkgs/commit/1dc854588093ff0b33d7fd10a6f1fad834494472)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39470787334/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fymx4l6j5b0sv1haysrnswha3l8jm7fa-python3.14-silero-vad-6.2.3-dist \
  /nix/store/6vc6qbvyk3zibh4g7y3ym399mchvbqpz-python3.13-silero-vad-6.2.3 \
  /nix/store/47pz97x9ap9s3vbjb2vxz4w7gpnv76w7-python3.14-silero-vad-6.2.3 \
  /nix/store/6w3yv4nqg0igh6nyj719cwvdzlhamvw7-python3.13-silero-vad-6.2.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgn8w1qfa7ys1bga16kdzx7f89m1cwvj-python3.13-silero-vad-6.2.3-dist \
  /nix/store/ylsdi0qiw91k52bjqlj7gja7lgz6wa9d-python3.13-silero-vad-6.2.3 \
  /nix/store/06g2bcbnd86sh79a7vrx1gwq8zlqvq0v-python3.14-silero-vad-6.2.3-dist \
  /nix/store/w15hg1hjmhirbdw3y462sqlch002c446-python3.14-silero-vad-6.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c99aprv0qgpm0fgi4b7xfvaj90zqyx9-python3.14-silero-vad-6.2.3-dist \
  /nix/store/4r325lj43ds80inj6k9il50llrw7471k-python3.13-silero-vad-6.2.3 \
  /nix/store/49yh44wp4j8l27hxzmsgkv7ar26rgyxq-python3.14-silero-vad-6.2.3 \
  /nix/store/pgbp6kyandk0hmbddkip66fbd6mkwfpl-python3.13-silero-vad-6.2.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.silero-vad
- python314Packages.silero-vad

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.silero-vad
- python314Packages.silero-vad

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.silero-vad
- python314Packages.silero-vad
