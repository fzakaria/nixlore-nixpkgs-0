From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seer: 2.6 -> 2.8
Date: Tue, 20 Oct 2026 05:40:05 +0000
Message-ID: <574631.c6284249918@nixpkgs.nixlore.dev>
In-Reply-To: <574631@nixpkgs.nixlore.dev>
References: <574631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574631#issuecomment-6284249918
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574631`
Commit: [`79f11b56f4da102748ff3da6146b31cbfb4fcd49`](https://github.com/NixOS/nixpkgs/commit/79f11b56f4da102748ff3da6146b31cbfb4fcd49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79f11b56f4da102748ff3da6146b31cbfb4fcd49..pull/574631/head))
Merge: [`e0073743abe6dac60c5a7a1c2261dd3ac8f3f848`](https://github.com/NixOS/nixpkgs/commit/e0073743abe6dac60c5a7a1c2261dd3ac8f3f848)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39374997930/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rk14dbfyp9ins2hlkdiin1kl02x9cg8z-seer-2.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zgrgzwv108dwjqm122yjna93zqc8147k-seer-2.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seer

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
