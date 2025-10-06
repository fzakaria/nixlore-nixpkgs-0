From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunarr: backport `cmake-4` incompatibility
Date: Mon, 06 Oct 2025 20:58:39 +0000
Message-ID: <449247.c3374093693@nixpkgs.nixlore.dev>
In-Reply-To: <449247@nixpkgs.nixlore.dev>
References: <449247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449247#issuecomment-3374093693
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449247`
Commit: `bc5b354ef0d3ac551c11450b125f66a381d04f4e`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- cbconvert
- cbconvert-gui
- opencpn

  :white_check_mark: 4 packages built:

- libunarr
- nanoboyadvance
- nixpkgs-manual
- yacreader

---

Error logs: `x86_64-linux`

cbconvert
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a0gph1qalvrfani4q9dmbjl8s2x1vlja-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/gen2brain/go-fitz
vendor/github.com/gen2brain/go-fitz/fitz_cgo.go:543:103: cannot use _Ctype_int(len(buf)) (value of int32 type _Ctype_int) as _Ctype_size_t value in variable declaration</pre>

opencpn
<pre>-- OpenSSL found /nix/store/cz9k6nhxjppa1kmyf5npd0g8l89xzilw-openssl-3.5.2-dev/include /nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib/libssl.so;/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib/libcrypto.so
-- CMAKE_MODULE_PATH : /build/source/model/cmake
-- Looking for lzma_auto_decoder in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so
-- Looking for lzma_auto_decoder in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so - found
-- Looking for lzma_easy_encoder in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so
-- Looking for lzma_easy_encoder in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so - found
-- Looking for lzma_lzma_preset in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so
-- Looking for lzma_lzma_preset in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so - found
-- Found LibLZMA: /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so (found version &quot;5.8.1&quot;)
-- Building with lzma support: /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so
-- Found LibELF...
--     ELF Lib: /nix/store/s00wdfaj0jzm91rjrvjzchrapb6366dw-elfutils-0.193-dev/include
--     ELF Include: /nix/store/5vlqyz0yh8rgb81m58kq3qjn6d5qabmn-elfutils-0.193/lib/libelf.so
-- Found GLIB: /nix/store/lp70a3fms2d1myir800dwhdyxnc0cfgg-glib-2.84.4-dev/include/glib-2.0;/nix/store/zqzyq9l84rfh3nv7cckh4q8ikl180h39-glib-2.84.4/lib/glib-2.0/include
-- Checking for one of the modules &#x27;libusb-1.0&#x27;
-- Found LIBUSB: /nix/store/d2rmdjjvgzgz1r97sqxrnxn1qal4xrrx-libusb-1.0.29-dev/include/libusb-1.0
-- Using system gtest libraries
-- Building tests
-- OpenSSL found /nix/store/cz9k6nhxjppa1kmyf5npd0g8l89xzilw-openssl-3.5.2-dev/include /nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib/libssl.so;/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib/libcrypto.so
-- Configuring incomplete, errors occurred!</pre>
