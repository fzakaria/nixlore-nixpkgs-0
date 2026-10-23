From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qxmpp: 1.16.1 -> 1.16.3
Date: Fri, 23 Oct 2026 15:48:35 +0000
Message-ID: <547304.c6368865096@nixpkgs.nixlore.dev>
In-Reply-To: <547304@nixpkgs.nixlore.dev>
References: <547304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547304#issuecomment-6368865096
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547304`
Commit: [`a06496de0e2ba2b35fc95804284fe435ecaa8801`](https://github.com/NixOS/nixpkgs/commit/a06496de0e2ba2b35fc95804284fe435ecaa8801) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a06496de0e2ba2b35fc95804284fe435ecaa8801..pull/547304/head))
Merge: [`8360713639f7f4cd7b2eea7efb02ee3d0de5ea0e`](https://github.com/NixOS/nixpkgs/commit/8360713639f7f4cd7b2eea7efb02ee3d0de5ea0e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39974058526/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/35z2qis1qzi6i7b9hp7v5vr3qli1rx2f-kaidan-0.16.0 \
  /nix/store/znq1j1fv11iss05h92vapdhv0ijidr90-qxmpp-1.16.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7d26kdcac5531y3diyk7p2ii5492p1qs-kaidan-0.16.0 \
  /nix/store/7mhwbifl8yzpzqp9cdl6v231swi97vk8-qxmpp-1.16.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- qxmpp
- kaidan

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- qxmpp
- kaidan

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
