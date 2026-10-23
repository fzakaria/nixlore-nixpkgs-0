From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutorrent: 5.3.12 -> 5.3.19
Date: Fri, 23 Oct 2026 01:43:37 +0000
Message-ID: <559971.c6355367021@nixpkgs.nixlore.dev>
In-Reply-To: <559971@nixpkgs.nixlore.dev>
References: <559971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559971#issuecomment-6355367021
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559971`
Commit: [`62f120dfd6cc7bdfff165f309ec23d7ab826e193`](https://github.com/NixOS/nixpkgs/commit/62f120dfd6cc7bdfff165f309ec23d7ab826e193) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62f120dfd6cc7bdfff165f309ec23d7ab826e193..pull/559971/head))
Merge: [`c08133c2a25acf2eaaf537225c7726870400abf6`](https://github.com/NixOS/nixpkgs/commit/c08133c2a25acf2eaaf537225c7726870400abf6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39884610193/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4kb82pqdf2vwlrc0r9wijjr8nmymjdk8-rutorrent-5.3.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0z6vk9277h30mln1jqvrn4zil275x9b2-rutorrent-5.3.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6r8bmrdv0clhaklybajzdx21axaqsny-rutorrent-5.3.16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rutorrent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rutorrent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rutorrent
