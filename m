From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuckya: init at 0-unstable-2026-09-25
Date: Tue, 29 Sep 2026 14:57:03 +0000
Message-ID: <530840.c5892796559@nixpkgs.nixlore.dev>
In-Reply-To: <530840@nixpkgs.nixlore.dev>
References: <530840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530840#issuecomment-5892796559
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`139e4f4`](https://github.com/Defelo/nixpkgs-review-gha/commit/139e4f486626410a9651e9ad8cff877f4b5515b8))

Command: `nixpkgs-review pr 530840 --tests`
Commit: [`6ef7d374a9de9e239eb7c5e8b69314ee5bda240b`](https://github.com/NixOS/nixpkgs/commit/6ef7d374a9de9e239eb7c5e8b69314ee5bda240b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ef7d374a9de9e239eb7c5e8b69314ee5bda240b..pull/530840/head))
Merge: [`15c4a37ca9c1dd94cca20cb1191c26f6e988f315`](https://github.com/NixOS/nixpkgs/commit/15c4a37ca9c1dd94cca20cb1191c26f6e988f315)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/36583243798/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qfjxfvjjd1w2cl4krm4iqp8fpyi8mqza-mastodon-4.7.2 \
  /nix/store/pvb0lp6m4sv30p98riykr3kmvqsx4l1l-chuckya-0-unstable-2026-09-25 \
  /nix/store/265dyvalfrz37vmf2nfpbm84m0x0rafw-vm-test-run-mastodon-standard \
  /nix/store/ng8n0kvvnwa2dkywqvv0y3pd4qrvh6iw-vm-test-run-mastodon-remote-postgresql
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wy772pq8rn2c41fq4lqivdjbd4pkr5af-chuckya-0-unstable-2026-09-25 \
  /nix/store/x804xijszcrwhs79pjsw7c2dlm24br91-mastodon-4.7.2
```
---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- mastodon.tests.mastodon.standard
- mastodon.tests.mastodon.remote-databases
:white_check_mark: 2 packages built:

- chuckya
- mastodon

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- mastodon
- chuckya
:grey_question: 2 packages not supported on this runner:

- mastodon.tests.mastodon.standard
- mastodon.tests.mastodon.remote-databases
