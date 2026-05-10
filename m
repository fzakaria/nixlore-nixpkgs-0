From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: 0.8.1 -> 0.8.3
Date: Sun, 10 May 2026 07:30:41 +0000
Message-ID: <518609.c4414733845@nixpkgs.nixlore.dev>
In-Reply-To: <518609@nixpkgs.nixlore.dev>
References: <518609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518609#issuecomment-4414733845
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518609`
Commit: [`572979d90e00ea6f5b7fc26c566c95d1a2ad532f`](https://github.com/NixOS/nixpkgs/commit/572979d90e00ea6f5b7fc26c566c95d1a2ad532f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/572979d90e00ea6f5b7fc26c566c95d1a2ad532f..pull/518609/head))
Merge: [`b1f725e4915835a2813e47b6220eaee44e1b6c65`](https://github.com/NixOS/nixpkgs/commit/b1f725e4915835a2813e47b6220eaee44e1b6c65)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25622816327

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518609-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qwxcqadjnsjrqaqs7zip697i9mmgh1mv-myanon-0.8.3 \
  /nix/store/866f8wfcwp5qpslzj2nf8zy3h2filhvp-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518609-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c5i18v3rc3ws7zc583gvmh75jp3jbh8a-myanon-0.8.3 \
  /nix/store/6y4xwcnjrs6cpdqbcw2m32s730xpqv2k-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518609-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/l12xm5njn9qzshcd3hndz8miwpfsihaq-myanon-0.8.3 \
  /nix/store/b0yf2hk6f9pl6qkh4mb2w61bdx8z12fa-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518609-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v4dx9hwp4scqwc1cfwy7x9sbh7mc7fjf-myanon-0.8.3 \
  /nix/store/9zyx988s4fdvfq325b2ks0fvb61mkh9y-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- myanon
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- myanon
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- myanon
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- myanon
- tests.config-nix-unit
