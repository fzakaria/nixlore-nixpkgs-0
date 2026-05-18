From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Skaware spring 2026
Date: Mon, 18 May 2026 16:37:53 +0000
Message-ID: <521530.c4479772431@nixpkgs.nixlore.dev>
In-Reply-To: <521530@nixpkgs.nixlore.dev>
References: <521530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521530#issuecomment-4479772431
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521530`
Commit: [`e661b428c4eed975700f837992e559bd271c7261`](https://github.com/NixOS/nixpkgs/commit/e661b428c4eed975700f837992e559bd271c7261) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e661b428c4eed975700f837992e559bd271c7261..pull/521530/head))
Merge: [`1069099222aae444511c02ba8231494915d4f85e`](https://github.com/NixOS/nixpkgs/commit/1069099222aae444511c02ba8231494915d4f85e)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26046183530

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- sdnotify-wrapper (skawarePackages.sdnotify-wrapper)
- sdnotify-wrapper.bin (skawarePackages.sdnotify-wrapper.bin)
- sdnotify-wrapper.doc (skawarePackages.sdnotify-wrapper.doc)

  :white_check_mark: 69 packages built:

- execline (skawarePackages.execline)
- execline-man-pages (skawarePackages.execline-man-pages)
- execline.bin (skawarePackages.execline.bin)
- execline.dev (skawarePackages.execline.dev)
- execline.doc (skawarePackages.execline.doc)
- execline.lib (skawarePackages.execline.lib)
- execline.man (skawarePackages.execline.man)
- fdtools
- fdtools.bin
- fdtools.dev
- fdtools.doc
- fdtools.lib
- fdtools.man
- mdevd (skawarePackages.mdevd)
- mdevd.bin (skawarePackages.mdevd.bin)
- mdevd.dev (skawarePackages.mdevd.dev)
- mdevd.doc (skawarePackages.mdevd.doc)
- nsss (skawarePackages.nsss)
- nsss.bin (skawarePackages.nsss.bin)
- nsss.dev (skawarePackages.nsss.dev)
- nsss.doc (skawarePackages.nsss.doc)
- nsss.lib (skawarePackages.nsss.lib)
- s6 (skawarePackages.s6)
- s6-dns (skawarePackages.s6-dns)
- s6-dns.bin (skawarePackages.s6-dns.bin)
- s6-dns.dev (skawarePackages.s6-dns.dev)
- s6-dns.doc (skawarePackages.s6-dns.doc)
- s6-dns.lib (skawarePackages.s6-dns.lib)
- s6-linux-init (skawarePackages.s6-linux-init)
- s6-linux-init.bin (skawarePackages.s6-linux-init.bin)
- s6-linux-init.dev (skawarePackages.s6-linux-init.dev)
- s6-linux-init.doc (skawarePackages.s6-linux-init.doc)
- s6-linux-utils (skawarePackages.s6-linux-utils)
- s6-linux-utils.bin (skawarePackages.s6-linux-utils.bin)
- s6-linux-utils.dev (skawarePackages.s6-linux-utils.dev)
- s6-linux-utils.doc (skawarePackages.s6-linux-utils.doc)
- s6-networking (skawarePackages.s6-networking)
- s6-networking.bin (skawarePackages.s6-networking.bin)
- s6-networking.dev (skawarePackages.s6-networking.dev)
- s6-networking.doc (skawarePackages.s6-networking.doc)
- s6-networking.lib (skawarePackages.s6-networking.lib)
- s6-networking.man (skawarePackages.s6-networking.man)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- s6-portable-utils.bin (skawarePackages.s6-portable-utils.bin)
- s6-portable-utils.dev (skawarePackages.s6-portable-utils.dev)
- s6-portable-utils.doc (skawarePackages.s6-portable-utils.doc)
- s6-portable-utils.man (skawarePackages.s6-portable-utils.man)
- s6-rc (skawarePackages.s6-rc)
- s6-rc.dev (skawarePackages.s6-rc.dev)
- s6-rc.doc (skawarePackages.s6-rc.doc)
- s6-rc.man (skawarePackages.s6-rc.man)
- s6.dev (skawarePackages.s6.dev)
- s6.doc (skawarePackages.s6.doc)
- s6.man (skawarePackages.s6.man)
- sequoia-chameleon-gnupg
- skalibs (skawarePackages.skalibs)
- skalibs.dev (skawarePackages.skalibs.dev)
- skalibs.doc (skawarePackages.skalibs.doc)
- skalibs.lib (skawarePackages.skalibs.lib)
- tipidee (skawarePackages.tipidee)
- tipidee.bin (skawarePackages.tipidee.bin)
- tipidee.dev (skawarePackages.tipidee.dev)
- tipidee.doc (skawarePackages.tipidee.doc)
- tipidee.lib (skawarePackages.tipidee.lib)
- utmps (skawarePackages.utmps)
- utmps.bin (skawarePackages.utmps.bin)
- utmps.dev (skawarePackages.utmps.dev)
- utmps.doc (skawarePackages.utmps.doc)
- utmps.lib (skawarePackages.utmps.lib)

---

Error logs: `x86_64-linux`

sdnotify-wrapper
<pre>/nix/store/ri6mhxfpmhkykvrpdpw03mpdaynwh8wm-sdnotify-wrapper.c:65:10: fatal error: skalibs/strerr2.h: No such file or directory
   65 | #include &lt;skalibs/strerr2.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- sdnotify-wrapper (skawarePackages.sdnotify-wrapper)
- sdnotify-wrapper.bin (skawarePackages.sdnotify-wrapper.bin)
- sdnotify-wrapper.doc (skawarePackages.sdnotify-wrapper.doc)

  :white_check_mark: 69 packages built:

- execline (skawarePackages.execline)
- execline-man-pages (skawarePackages.execline-man-pages)
- execline.bin (skawarePackages.execline.bin)
- execline.dev (skawarePackages.execline.dev)
- execline.doc (skawarePackages.execline.doc)
- execline.lib (skawarePackages.execline.lib)
- execline.man (skawarePackages.execline.man)
- fdtools
- fdtools.bin
- fdtools.dev
- fdtools.doc
- fdtools.lib
- fdtools.man
- mdevd (skawarePackages.mdevd)
- mdevd.bin (skawarePackages.mdevd.bin)
- mdevd.dev (skawarePackages.mdevd.dev)
- mdevd.doc (skawarePackages.mdevd.doc)
- nsss (skawarePackages.nsss)
- nsss.bin (skawarePackages.nsss.bin)
- nsss.dev (skawarePackages.nsss.dev)
- nsss.doc (skawarePackages.nsss.doc)
- nsss.lib (skawarePackages.nsss.lib)
- s6 (skawarePackages.s6)
- s6-dns (skawarePackages.s6-dns)
- s6-dns.bin (skawarePackages.s6-dns.bin)
- s6-dns.dev (skawarePackages.s6-dns.dev)
- s6-dns.doc (skawarePackages.s6-dns.doc)
- s6-dns.lib (skawarePackages.s6-dns.lib)
- s6-linux-init (skawarePackages.s6-linux-init)
- s6-linux-init.bin (skawarePackages.s6-linux-init.bin)
- s6-linux-init.dev (skawarePackages.s6-linux-init.dev)
- s6-linux-init.doc (skawarePackages.s6-linux-init.doc)
- s6-linux-utils (skawarePackages.s6-linux-utils)
- s6-linux-utils.bin (skawarePackages.s6-linux-utils.bin)
- s6-linux-utils.dev (skawarePackages.s6-linux-utils.dev)
- s6-linux-utils.doc (skawarePackages.s6-linux-utils.doc)
- s6-networking (skawarePackages.s6-networking)
- s6-networking.bin (skawarePackages.s6-networking.bin)
- s6-networking.dev (skawarePackages.s6-networking.dev)
- s6-networking.doc (skawarePackages.s6-networking.doc)
- s6-networking.lib (skawarePackages.s6-networking.lib)
- s6-networking.man (skawarePackages.s6-networking.man)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- s6-portable-utils.bin (skawarePackages.s6-portable-utils.bin)
- s6-portable-utils.dev (skawarePackages.s6-portable-utils.dev)
- s6-portable-utils.doc (skawarePackages.s6-portable-utils.doc)
- s6-portable-utils.man (skawarePackages.s6-portable-utils.man)
- s6-rc (skawarePackages.s6-rc)
- s6-rc.dev (skawarePackages.s6-rc.dev)
- s6-rc.doc (skawarePackages.s6-rc.doc)
- s6-rc.man (skawarePackages.s6-rc.man)
- s6.dev (skawarePackages.s6.dev)
- s6.doc (skawarePackages.s6.doc)
- s6.man (skawarePackages.s6.man)
- sequoia-chameleon-gnupg
- skalibs (skawarePackages.skalibs)
- skalibs.dev (skawarePackages.skalibs.dev)
- skalibs.doc (skawarePackages.skalibs.doc)
- skalibs.lib (skawarePackages.skalibs.lib)
- tipidee (skawarePackages.tipidee)
- tipidee.bin (skawarePackages.tipidee.bin)
- tipidee.dev (skawarePackages.tipidee.dev)
- tipidee.doc (skawarePackages.tipidee.doc)
- tipidee.lib (skawarePackages.tipidee.lib)
- utmps (skawarePackages.utmps)
- utmps.bin (skawarePackages.utmps.bin)
- utmps.dev (skawarePackages.utmps.dev)
- utmps.doc (skawarePackages.utmps.doc)
- utmps.lib (skawarePackages.utmps.lib)

---

Error logs: `aarch64-linux`

sdnotify-wrapper
<pre>/nix/store/ri6mhxfpmhkykvrpdpw03mpdaynwh8wm-sdnotify-wrapper.c:65:10: fatal error: skalibs/strerr2.h: No such file or directory
   65 | #include &lt;skalibs/strerr2.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 46 packages built:

- execline (skawarePackages.execline)
- execline-man-pages (skawarePackages.execline-man-pages)
- execline.bin (skawarePackages.execline.bin)
- execline.dev (skawarePackages.execline.dev)
- execline.doc (skawarePackages.execline.doc)
- execline.lib (skawarePackages.execline.lib)
- execline.man (skawarePackages.execline.man)
- nsss (skawarePackages.nsss)
- nsss.bin (skawarePackages.nsss.bin)
- nsss.dev (skawarePackages.nsss.dev)
- nsss.doc (skawarePackages.nsss.doc)
- nsss.lib (skawarePackages.nsss.lib)
- s6 (skawarePackages.s6)
- s6-dns (skawarePackages.s6-dns)
- s6-dns.bin (skawarePackages.s6-dns.bin)
- s6-dns.dev (skawarePackages.s6-dns.dev)
- s6-dns.doc (skawarePackages.s6-dns.doc)
- s6-dns.lib (skawarePackages.s6-dns.lib)
- s6-networking (skawarePackages.s6-networking)
- s6-networking.bin (skawarePackages.s6-networking.bin)
- s6-networking.dev (skawarePackages.s6-networking.dev)
- s6-networking.doc (skawarePackages.s6-networking.doc)
- s6-networking.lib (skawarePackages.s6-networking.lib)
- s6-networking.man (skawarePackages.s6-networking.man)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- s6-portable-utils.bin (skawarePackages.s6-portable-utils.bin)
- s6-portable-utils.dev (skawarePackages.s6-portable-utils.dev)
- s6-portable-utils.doc (skawarePackages.s6-portable-utils.doc)
- s6-portable-utils.man (skawarePackages.s6-portable-utils.man)
- s6-rc (skawarePackages.s6-rc)
- s6-rc.dev (skawarePackages.s6-rc.dev)
- s6-rc.doc (skawarePackages.s6-rc.doc)
- s6-rc.man (skawarePackages.s6-rc.man)
- s6.dev (skawarePackages.s6.dev)
- s6.doc (skawarePackages.s6.doc)
- s6.man (skawarePackages.s6.man)
- sequoia-chameleon-gnupg
- skalibs (skawarePackages.skalibs)
- skalibs.dev (skawarePackages.skalibs.dev)
- skalibs.doc (skawarePackages.skalibs.doc)
- skalibs.lib (skawarePackages.skalibs.lib)
- utmps (skawarePackages.utmps)
- utmps.bin (skawarePackages.utmps.bin)
- utmps.dev (skawarePackages.utmps.dev)
- utmps.doc (skawarePackages.utmps.doc)
- utmps.lib (skawarePackages.utmps.lib)
