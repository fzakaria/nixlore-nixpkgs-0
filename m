From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vespa-cli: 8.697.20 -> 8.738.17
Date: Fri, 23 Oct 2026 07:44:58 +0000
Message-ID: <554994.c6360078591@nixpkgs.nixlore.dev>
In-Reply-To: <554994@nixpkgs.nixlore.dev>
References: <554994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554994#issuecomment-6360078591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554994`
Commit: [`92aca525ba2ed340d159639d8a65282877643ef3`](https://github.com/NixOS/nixpkgs/commit/92aca525ba2ed340d159639d8a65282877643ef3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92aca525ba2ed340d159639d8a65282877643ef3..pull/554994/head))
Merge: [`512178209f2479e62a1014cc13263611631b27fb`](https://github.com/NixOS/nixpkgs/commit/512178209f2479e62a1014cc13263611631b27fb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39919158220/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lldxy1kqmvsrxvjhl5pg4m76dnz20v52-vespa-cli-8.738.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0gbj2awm4qds0nwr99mlc2slbp5hvqwm-vespa-cli-8.738.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vespa-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vespa-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vespa-cli
