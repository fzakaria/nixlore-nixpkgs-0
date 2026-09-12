From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa-agent-skills: fix hash
Date: Sat, 12 Sep 2026 18:31:44 +0000
Message-ID: <562662.c5647860789@nixpkgs.nixlore.dev>
In-Reply-To: <562662@nixpkgs.nixlore.dev>
References: <562662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562662#issuecomment-5647860789
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 562662`
Commit: [`7e0efa280974a329491dc5c84287a240758c2d93`](https://github.com/NixOS/nixpkgs/commit/7e0efa280974a329491dc5c84287a240758c2d93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e0efa280974a329491dc5c84287a240758c2d93..pull/562662/head))
Merge: [`301a6265b7b9c09ccfa342c09935fb1ed77319db`](https://github.com/NixOS/nixpkgs/commit/301a6265b7b9c09ccfa342c09935fb1ed77319db)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/34711155152/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cj2rj1x95phbs1rr1f5295nxlp139m99-exa-agent-skills-2026.09.11-e7de871
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2kbrs8m244623p7yz156nf3anc4g4q68-exa-agent-skills-2026.09.11-e7de871
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/46gn3jpna96yn9k7jca5d7ffpg4ms4a9-exa-agent-skills-2026.09.11-e7de871
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- exa-agent-skills

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- exa-agent-skills

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- exa-agent-skills
