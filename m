From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsr: init at 0.5.0-beta
Date: Sun, 22 Nov 2026 08:29:42 +0000
Message-ID: <591626.c7076552007@nixpkgs.nixlore.dev>
In-Reply-To: <591626@nixpkgs.nixlore.dev>
References: <591626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591626#issuecomment-7076552007
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591626`
Commit: [`e46967189c55bb02ff7ff97e56c26ed0c318d682`](https://github.com/NixOS/nixpkgs/commit/e46967189c55bb02ff7ff97e56c26ed0c318d682) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e46967189c55bb02ff7ff97e56c26ed0c318d682..pull/591626/head))
Merge: [`e65b80e63a6f146cd596dbceb8cb04c3d9ec43ee`](https://github.com/NixOS/nixpkgs/commit/e65b80e63a6f146cd596dbceb8cb04c3d9ec43ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44999256250/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0l909wnni8wzvadmlfx98bxljrgm768-localsr-0.5.0-beta
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hqd8qfg6c1zmjd18ffvjb0gvm7az2dx-localsr-0.5.0-beta
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z759r0rz62amlapfp1qavm8cp010x5vk-localsr-0.5.0-beta
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- localsr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- localsr

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- localsr
