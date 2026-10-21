From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix darwin build by defaulting to GTK3
Date: Wed, 21 Oct 2026 07:58:37 +0000
Message-ID: <576728.c6311039729@nixpkgs.nixlore.dev>
In-Reply-To: <576728@nixpkgs.nixlore.dev>
References: <576728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576728#issuecomment-6311039729
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576728`
Commit: [`a301cf532912360ac85502fbcd643ffabf9c1326`](https://github.com/NixOS/nixpkgs/commit/a301cf532912360ac85502fbcd643ffabf9c1326) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a301cf532912360ac85502fbcd643ffabf9c1326..pull/576728/head))
Merge: [`0e04d8f443831a0724af61096cd6a5474ab96162`](https://github.com/NixOS/nixpkgs/commit/0e04d8f443831a0724af61096cd6a5474ab96162)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/39564752161/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/0dy8z4k8jii8kk55xkp2lw5rxq3dzj52-vim-full-9.2.1164 \
  /nix/store/gf7cnd0gha1q6zzb6wpy65msrnymjgr1-vim-full-9.2.1164-xxd \
  /nix/store/k98wpmmmycwd4jryzzxdnqbhkbp9izrg-vim-with-vim-addon-nix-using-plug-bin \
  /nix/store/jcnz4f6p388i76q5v0wiy64633nnmsbf-vim-with-vim-addon-nix-bin
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- vim-full (tests.vim.test-all-plugins-have-vimPlugin-true)
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_plug
