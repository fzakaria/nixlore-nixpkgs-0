From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.41.0-unstable-2026-07-06 -> 0.44.0
Date: Sat, 18 Jul 2026 17:40:54 +0000
Message-ID: <542826.rc3608855811@nixpkgs.nixlore.dev>
In-Reply-To: <542826.patch.04603aa37746@nixpkgs.nixlore.dev>
References: <542826@nixpkgs.nixlore.dev> <542826.patch.04603aa37746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542826#discussion_r3608855811
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix

We can switch to `tag` and, as others have said, `hash` needs to be updated.

```
    tag = "v${version}";
    hash = "sha256-vRGZoQtjsL42ga07fOfEjccKRidAhqgwHBoKs++62Ls=";
```
