From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] invoiceplane: fix build
Date: Thu, 28 Aug 2025 13:03:32 +0000
Message-ID: <437512.c3233420361@nixpkgs.nixlore.dev>
In-Reply-To: <437512@nixpkgs.nixlore.dev>
References: <437512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437512#issuecomment-3233420361
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work for me.  (just FYI, no idea what this package even is)
```
((89629da5))> nix build -f. invoiceplane
error: hash mismatch in fixed-output derivation '/nix/store/kkjv2mpa6nh28l6izwhsnh91x33dr5rg-invoiceplane-composer-vendor-1.6.3.drv':
         specified: sha256-UCYAnECuIbIYg1T4I8I9maXVKXJc1zkyauBuIy5frTY=
            got:    sha256-6WpImBTYyKR6km2lwU7l3oMHZ58+/ZjzH9FXryoinUQ=
error: 1 dependencies of derivation '/nix/store/gfhqqn728pzypcznvdcg97kklh2llp9h-invoiceplane-1.6.3.drv' failed to build
```
