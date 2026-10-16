From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: drop mbedtls
Date: Fri, 16 Oct 2026 18:36:27 +0000
Message-ID: <574931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574931
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream intends to cease development of mbedtls by April 2027.
https://lists.trustedfirmware.org/archives/list/mbed-tls@lists.trustedfirmware.org/thread/YPIGCB7WN6GCHOGEGKOJXUYAP7OK527W/#BSRM3JY6JFNWWEHKMY4JQQON5QB3LP5U

Let's already start trying to reduce mbedtls usage as much as possible to reduce fallout later on.

### Direct dependencies

- [ ] gauche
- [ ] gaucheBootstrap
- [ ] obs-studio
- [ ] linphonePackages.bctoolbox
- [ ] linphonePackages.bc-mbedtls
- [ ] godot
- [ ] haxe
- [ ] dillo
- [x] dislocker: https://github.com/NixOS/nixpkgs/pull/575164
- [ ] dolphin-emu
- [ ] dolphin-emu-primehack
- [ ] emacsPackages.jabber
- [ ] hashlink
- [ ] hyperhdr
- [ ] hyperion-ng
- [ ] imhex
- [ ] l8w8
- [ ] lib60870
- [ ] libajantv2
- [ ] libiec61850
- [ ] librist
- [ ] lutris
- [ ] nanomq
- [ ] neko
- [ ] nng
- [ ] ocsp-server
- [ ] open62541
- [ ] openrgb
- [ ] palera1n
- [ ] picotool
- [ ] pihole-ftl
- [ ] pragtical
- [ ] ps3netsrv
- [ ] retroarch-bare
- [ ] shadowsocks-libev
- [ ] shaka-packager
- [ ] sratoolkit
- [ ] srsran
- [ ] vde2
- [ ] ocamlPackages.bytesrw
- [ ] python3Packages.pynng
- [ ] rPackages.nanonext

### Vendored mbedtls

- [ ] canokey-qemu
- [ ] canokey-usbip
- [ ] l8w8jwt
- [ ] openthread-border-router

### Other uses/needs closer investigation

- [ ] ledfx
- [ ] micropython
- [ ] privoxy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574931
