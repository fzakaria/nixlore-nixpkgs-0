From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partclone: 0.3.48 -> 0.3.50
Date: Thu, 22 Oct 2026 11:46:50 +0000
Message-ID: <564649.c6339962289@nixpkgs.nixlore.dev>
In-Reply-To: <564649@nixpkgs.nixlore.dev>
References: <564649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564649#issuecomment-6339962289
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564649`
Commit: [`e612d4b36913aeb139143257eddd0e65f1602511`](https://github.com/NixOS/nixpkgs/commit/e612d4b36913aeb139143257eddd0e65f1602511) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e612d4b36913aeb139143257eddd0e65f1602511..pull/564649/head))
Merge: [`5daefc4b3b2e3a7c42173e537812585c377f1568`](https://github.com/NixOS/nixpkgs/commit/5daefc4b3b2e3a7c42173e537812585c377f1568)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39772220427/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32zs2syx4b0rr1xwrx2n9w06bymwvqg9-partclone-0.3.50 \
  /nix/store/ikblm0m1kbwsyyzvqrj9gff0pr53zjra-unblob-26.6.4 \
  /nix/store/spylyi7l9balih04an9b57wkc7ivhjh7-unblob-26.6.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flb08cmnwfzar66394q50cz8ncwxyn3z-partclone-0.3.50 \
  /nix/store/rxsdl0ik612mw53vcs1yaph1rlpn6fcl-unblob-26.6.4 \
  /nix/store/frzy5715nr1iffzc4mshzl01svjcp85h-unblob-26.6.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- partclone
- unblob

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- partclone
- unblob

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
