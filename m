From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-gyre, tex-gyre-math: use installFonts hook
Date: Thu, 10 Sep 2026 21:01:19 +0000
Message-ID: <519004.c5625379245@nixpkgs.nixlore.dev>
In-Reply-To: <519004@nixpkgs.nixlore.dev>
References: <519004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519004#issuecomment-5625379245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tex-gyre-math:

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/1zr7g939a4sbw83f1lnmfwsfxrk0lsha-tex-gyre-termes-math-1.543.drv':
┃          specified: sha256-tQY8wn9Qu9YvyveMy57N4qTHAcbj0pz9up5C/dgYRF0=
┃             got:    sha256-BmAfXS2GJ3LXZT5LHXSbnbY/yFykprA+fh/CgJFja8w=
┃ error: hash mismatch in fixed-output derivation '/nix/store/a1wr4smb381nd0hzw9wh6ci9d51w9zgx-tex-gyre-bonum-math-1.005.drv':
┃          specified: sha256-ztm586iQf2ikvFcWkmPNEMWa/AI2mJbgVL3iFv/sSv4=
┃             got:    sha256-RoCCyE04nXdpJypWt/UbP3AyJcD7CX9t92CKJoz0a0o=
┃ error: hash mismatch in fixed-output derivation '/nix/store/ngadabc4vdhvqim63sixhfdcns5vvn4k-tex-gyre-schola-math-1.533.drv':
┃          specified: sha256-trgBvprw9GBRIm6uHjGCk3IZtr2PEekqTaqkOPtdZEo=
┃             got:    sha256-3x3v/tCoqre1Kdw2zgxPvQaMLNmA2S8Rmfl54jBhc2w=
┃ error: hash mismatch in fixed-output derivation '/nix/store/32qlz0q647cqzmqfnqqy1d8zhyx9qsgm-tex-gyre-pagella-math-1.632.drv':
┃          specified: sha256-0zjeLGTCNKV6QEI1ButBEXYnwqEbefwwUGilfluw4nM=
┃             got:    sha256-o/jrEbc+DFx7SP4wKGKjiQys0g0FSr6l+ihgqkMSOYA=
```

tex-gyre is the same
