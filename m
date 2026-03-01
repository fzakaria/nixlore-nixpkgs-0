From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: noto-fonts-subset (affecting libreoffice)
Date: Sun, 01 Mar 2026 08:20:09 +0000
Message-ID: <495219.c3979477733@nixpkgs.nixlore.dev>
In-Reply-To: <495219@nixpkgs.nixlore.dev>
References: <495219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495219#issuecomment-3979477733
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please reopen this issue @Stebalien
This also affects the current `stirling-pdf` package, so I'm also tagging the maintainer here @TomaSajt

Stirling-pdf package is in the process of a big update/refactoring, which may or may not solve it without any patches.

```console
error: builder for '/nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv' failed with exit code 1;
       last 2 log lines:
       > cp: missing destination file operand after '/nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset/share/fonts/noto/'
       > Try 'cp --help' for more information.
       For full logs, run:
               nix log /nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv
error: 1 dependencies of derivation '/nix/store/3jfbc1vhp0z87gdbrf2lxsmzhmnm1wq8-fonts.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9kp4jpr45a34dd4pnq0gsvns35ki3mn8-libreoffice-25.2.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ngjcif1m2midmmqxb0ihyh9gplnzqakz-libreoffice-25.2.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rff5jnncnkx0z19wgdc8di6aiq115ryz-libreoffice-25.2.6.2-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/phxsxckvggl4an6kbiip9gp0cd1dwwpw-unoconv-0.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9nan69dn2xfmqln7cdjd057frma4wncl-libreoffice-25.2.6.2-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9kdqcqziznb4k2v2i11dsqv3s7pv33ha-system-path.drv' failed to build
error: 2 dependencies of derivation '/nix/store/8bsg514kz67f50c4zpg4bl3l8v0kmnz2-unit-stirling-pdf.service.drv' failed to build
error: 2 dependencies of derivation '/nix/store/n8db40gls41x9v7ffz12b14c6x09z2k6-unit-stirling-pdf.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nqqv7mcalx04is3b7sz3g6byschlbzmy-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pkprhz9nav7xy7l5dlv88ccwdyym98ld-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ja3iwqj9a34dyiy2p50a59blljlg2zh0-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3yhh4961x3wckkn098666z46ikh1liwn-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ladv1d8bssx2i0gkdjw77zd32g8h92h3-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/czy559dhc9cm5qvjhbicm2wm8rk8r361-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vhzxxf4hlh047ahglplsr60yw9k40rag-nixos-system-nixos-main-26.05.20260227.dd9b079.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/bs/dotfiles/.config/nixos-config/#nixosConfigurations."nixos-main".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
