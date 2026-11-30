From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: 10.4.0 -> 10.5.0
Date: Mon, 30 Nov 2026 06:15:13 +0000
Message-ID: <595302.c7270458215@nixpkgs.nixlore.dev>
In-Reply-To: <595302@nixpkgs.nixlore.dev>
References: <595302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595302#issuecomment-7270458215
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595302`
Commit: [`63af44f97a994dc5ef615fa6c4e178eb7bae762a`](https://github.com/NixOS/nixpkgs/commit/63af44f97a994dc5ef615fa6c4e178eb7bae762a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63af44f97a994dc5ef615fa6c4e178eb7bae762a..pull/595302/head))
Merge: [`56b9e67b61d73601f85426315179945b388ce68a`](https://github.com/NixOS/nixpkgs/commit/56b9e67b61d73601f85426315179945b388ce68a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46358965707/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/644mlip14wacqnrds0vzdkxsfgr4vb1a-gitlab-duo-10.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ba07vbbcn4hlaxz8gyyin8m1dzlyr7d-gitlab-duo-10.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitlab-duo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitlab-duo

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitlab-duo
