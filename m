From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinit: 2.2.0 -> 2.3.0
Date: Thu, 22 Oct 2026 05:28:59 +0000
Message-ID: <573078.c6333496349@nixpkgs.nixlore.dev>
In-Reply-To: <573078@nixpkgs.nixlore.dev>
References: <573078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573078#issuecomment-6333496349
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573078`
Commit: [`a9b0204fca2f853a2b42868b5b45620fad5017cf`](https://github.com/NixOS/nixpkgs/commit/a9b0204fca2f853a2b42868b5b45620fad5017cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9b0204fca2f853a2b42868b5b45620fad5017cf..pull/573078/head))
Merge: [`78cbc409377b598e21a524ab3fafa3e9678c7c6d`](https://github.com/NixOS/nixpkgs/commit/78cbc409377b598e21a524ab3fafa3e9678c7c6d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39440285369/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7kvvx8cnxszkqn5hyjvgrf5s5ihqg23w-pinit-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4lfrsr15z7gsifv6piy8i06w011lwn39-pinit-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pinit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pinit

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
