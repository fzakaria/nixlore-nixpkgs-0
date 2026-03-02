From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: set NODE_PATH for sharp
Date: Mon, 02 Mar 2026 14:30:49 +0000
Message-ID: <495774.c3984757301@nixpkgs.nixlore.dev>
In-Reply-To: <495774@nixpkgs.nixlore.dev>
References: <495774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495774#issuecomment-3984757301
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495774 -a zipline.tests`
Commit: [`f797c11c6a3225ceb5d36485a331a47ad34fda42`](https://github.com/NixOS/nixpkgs/commit/f797c11c6a3225ceb5d36485a331a47ad34fda42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f797c11c6a3225ceb5d36485a331a47ad34fda42..pull/495774/head))
Merge: [`4f5c9b737e955f7f695bac8b880c3bb143ec7a43`](https://github.com/NixOS/nixpkgs/commit/4f5c9b737e955f7f695bac8b880c3bb143ec7a43)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22580155374

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495774-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g16yva3v2znvrpqa0j55cppxf20x1p0m-zipline-4.4.2 \
  /nix/store/03ijzs0vmvhd8dvmj6j8g4d28k8rw0q3-vm-test-run-zipline
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline
