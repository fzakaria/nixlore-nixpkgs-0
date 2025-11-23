From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-{gui,server}: 2.2.54 -> 2.2.55
Date: Sun, 23 Nov 2025 15:40:10 +0000
Message-ID: <463667.c3568089327@nixpkgs.nixlore.dev>
In-Reply-To: <463667@nixpkgs.nixlore.dev>
References: <463667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463667#issuecomment-3568089327
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463667  -a gns3-gui.passthru.tests.version -a nixosTests.gns3-server -a gns3-server.passthru.tests.version`
Commit: [`1bfcdce7f7b4ff0a37b5096189c5dba27facad92`](https://github.com/NixOS/nixpkgs/commit/1bfcdce7f7b4ff0a37b5096189c5dba27facad92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1bfcdce7f7b4ff0a37b5096189c5dba27facad92..pull/463667/head))
Merge: [`c796c220ba86f2ba8ad956de0b7ae68b6fd3970d`](https://github.com/NixOS/nixpkgs/commit/c796c220ba86f2ba8ad956de0b7ae68b6fd3970d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19613435877

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463667-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/07ixcglwfql31lsf9f2di338nbjqixr5-gns3-gui-2.2.55 \
  /nix/store/1arcrp555xiszghh19sgwnb7789jprzz-gns3-gui-2.2.55-dist \
  /nix/store/f420in3i5a6q8vcw4xf46xlgby18jxz0-gns3-gui-2.2.55-test-version \
  /nix/store/2k9c8rjldv6dv4bccg8slsc3pn65bc41-gns3-server-2.2.55 \
  /nix/store/791wkyffvri7bxmzmd0nnzcpxb4lb797-gns3-server-2.2.55-dist \
  /nix/store/hvw36q5blrwm02f0k6f9xs2q1z560q4s-gns3-server-2.2.55-test-version \
  /nix/store/34hiy8qkcdc9wpq2k9zgdnplrczxkw14-vm-test-run-gns3-server
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.gns3-server

  :white_check_mark: 6 packages built:

- gns3-gui (gns3Packages.guiPreview, gns3Packages.guiStable)
- gns3-gui.dist (gns3Packages.guiPreview.dist, gns3Packages.guiStable.dist)
- gns3-gui.passthru.tests.version
- gns3-server (gns3Packages.serverPreview, gns3Packages.serverStable)
- gns3-server.dist (gns3Packages.serverPreview.dist, gns3Packages.serverStable.dist)
- gns3-server.passthru.tests.version
