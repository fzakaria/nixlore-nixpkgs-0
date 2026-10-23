From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtermcontrol: 3.10 -> 3.11
Date: Fri, 23 Oct 2026 04:34:39 +0000
Message-ID: <557858.c6357463150@nixpkgs.nixlore.dev>
In-Reply-To: <557858@nixpkgs.nixlore.dev>
References: <557858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557858#issuecomment-6357463150
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557858`
Commit: [`ababcadff7734eb7c77286d18b8b543c0972f315`](https://github.com/NixOS/nixpkgs/commit/ababcadff7734eb7c77286d18b8b543c0972f315) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ababcadff7734eb7c77286d18b8b543c0972f315..pull/557858/head))
Merge: [`f8f3af4928341aea20a0d9b044c95c1a31e2ae52`](https://github.com/NixOS/nixpkgs/commit/f8f3af4928341aea20a0d9b044c95c1a31e2ae52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39900645254/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ynryi3cawfpxdgdp553z87594q745rf-xtermcontrol-3.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03jb0r1m8jzkfdjs8p9nl42953vm6sf3-xtermcontrol-3.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjfbhqxng4dagfb4ggaxh46xigypmma1-xtermcontrol-3.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xtermcontrol

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xtermcontrol

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xtermcontrol
