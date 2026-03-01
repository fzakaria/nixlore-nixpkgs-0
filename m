From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: noto-fonts-subset (affecting libreoffice)
Date: Sun, 01 Mar 2026 10:36:03 +0000
Message-ID: <495219.c3979716535@nixpkgs.nixlore.dev>
In-Reply-To: <495219@nixpkgs.nixlore.dev>
References: <495219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495219#issuecomment-3979716535
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok from what I see

```console
$ nix-store --query --requisites "/nix/store/m87jg1nyi2kzx1kmyawigsi3c4afwj0v-unoconv-0.9.0" | grep libreoffice
/nix/store/gsad6qszqwih2gqgf52wxski1bc1mdw0-libreoffice-25.2.6.2

$ nix-store --query --referrers-closure "/nix/store/m87jg1nyi2kzx1kmyawigsi3c4afwj0v-unoconv-0.9.0"
/nix/store/m87jg1nyi2kzx1kmyawigsi3c4afwj0v-unoconv-0.9.0
/nix/store/38ndm0hiqpaa9wqxzhd7i51928nwckzi-unit-stirling-pdf.service
/nix/store/4r1kip45khvdp2snbiy1z02y73q3fzzh-system-units
/nix/store/7fwhc83dfp9gi024r272mlydrsqqijdj-unit-stirling-pdf.service
```

This probably means it will be fixed once the libreoffice fix comes into nixos-unstable.
