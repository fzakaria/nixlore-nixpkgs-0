From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xhtml2pdf: 0.2.17 -> 0.2.29
Date: Mon, 26 Oct 2026 05:05:15 +0000
Message-ID: <562568.c6408666091@nixpkgs.nixlore.dev>
In-Reply-To: <562568@nixpkgs.nixlore.dev>
References: <562568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562568#issuecomment-6408666091
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562568`
Commit: [`b683c57d2ed15803f7d64636f832a8e96a15b339`](https://github.com/NixOS/nixpkgs/commit/b683c57d2ed15803f7d64636f832a8e96a15b339) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b683c57d2ed15803f7d64636f832a8e96a15b339..pull/562568/head))
Merge: [`9b35810430e703e3baeb69dc36b2a4f5bab167d9`](https://github.com/NixOS/nixpkgs/commit/9b35810430e703e3baeb69dc36b2a4f5bab167d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267446000/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89c7ci8rsnf8qfb1w4sn7m9hbrvmp9ai-python3.14-xhtml2pdf-0.2.27-dist \
  /nix/store/jaq7ycccwppw8hd6b40n9cxdgc33k59f-maigret-0.6.6-dist \
  /nix/store/jkqh6676d95khqg5q0rrc3kbdl1jh22f-maigret-0.6.6 \
  /nix/store/ysxxdq62rzykayvp2lm17g44gwcvn895-python3.14-xhtml2pdf-0.2.27 \
  /nix/store/9akdz42bkgjs15bjvd6jpvncd7f7z8iy-python3.13-xhtml2pdf-0.2.27 \
  /nix/store/2b800cszvf8scxavxdkc5dp26fxnn2w2-python3.13-xhtml2pdf-0.2.27-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwnwibxq238vvgdi64z3w6xdivibyivw-maigret-0.6.6-dist \
  /nix/store/dfzsdpsb9m3w9qcmmkdf3zs1a8dxrc6s-python3.13-xhtml2pdf-0.2.27 \
  /nix/store/gj3c6m3yc0d974npnxs7lyw0f6y9gbiq-python3.14-xhtml2pdf-0.2.27-dist \
  /nix/store/a7wq93fyzjb90jaaz3z30jayv6r0jrx0-python3.13-xhtml2pdf-0.2.27-dist \
  /nix/store/fybp3xgb7wx7vwb9l96790anyv1clyd9-maigret-0.6.6 \
  /nix/store/x3yhi5r423a468h001j7a3lkjnah4r8i-python3.14-xhtml2pdf-0.2.27
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 3 packages built:

- python314Packages.xhtml2pdf
- python313Packages.xhtml2pdf
- maigret

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 3 packages built:

- python314Packages.xhtml2pdf
- python313Packages.xhtml2pdf
- maigret
