From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: move gi-docgen docs automatically
Date: Mon, 02 Nov 2026 14:15:13 +0000
Message-ID: <482888.r5737875666@nixpkgs.nixlore.dev>
In-Reply-To: <482888@nixpkgs.nixlore.dev>
References: <482888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482888#pullrequestreview-5737875666
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The release note file is still 26.05

`nixpkgs-review pr 482888 -p babl -p devhelp -p eog -p evince -p fwupd -p gcr_3 -p gcr_4 -p gdk-pixbuf -p gegl -p ghex -p glib -p gnome-builder -p gnome-online-accounts -p gnome-shell -p gssdp_1_6 -p gtk-vnc -p gtk4 -p gupnp_1_6 -p gusb -p json-glib -p jsonrpc-glib -p libadwaita -p libdex -p libgflow -p libgtkflow3 -p libgtkflow4 -p libgweather -p libhandy -p libmanette -p libopenmpt -p libpanel -p libportal -p libproxy -p librsvg -p libsecret -p libshumate -p libspelling -p nautilus -p pango -p papers -p template-glib -p tinysparql -p vips -p vte -p gimp -p gtksourceview5 -p kdePackages.kdoctools -p libpeas2 -p libpeas -p librest -p libsoup_3 -p webkitgtk_6_0 -p webkitgtk_4_1`

fails with lots of

```
error: Cannot build '/nix/store/7bv0bvxrlb1macma4lyzri5hqcd3s4qq-patchelf-0.15.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fd4fh6ihj64j12j3zwyg0lg04swrwwcd-patchelf-0.15.2
       Last 25 log lines:
       > make[1]: Entering directory '/build/patchelf-0.15.2/src'
       > make[2]: Entering directory '/build/patchelf-0.15.2/src'
       > make[2]: Nothing to be done for 'install-data-am'.
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/mkdir -p '/nix/store/fd4fh6ihj64j12j3zwyg0lg04swrwwcd-patchelf-0.15.2/bin'
       >   /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/install -c patchelf '/nix/store/fd4fh6ihj64j12j3zwyg0lg04swrwwcd-patchelf-0.15.2/bin'
       > make[2]: Leaving directory '/build/patchelf-0.15.2/src'
       > make[1]: Leaving directory '/build/patchelf-0.15.2/src'
       > Making install in tests
       > make[1]: Entering directory '/build/patchelf-0.15.2/tests'
       > make[2]: Entering directory '/build/patchelf-0.15.2/tests'
       > make[2]: Nothing to be done for 'install-exec-am'.
       > make[2]: Nothing to be done for 'install-data-am'.
       > make[2]: Leaving directory '/build/patchelf-0.15.2/tests'
       > make[1]: Leaving directory '/build/patchelf-0.15.2/tests'
       > make[1]: Entering directory '/build/patchelf-0.15.2'
       > make[2]: Entering directory '/build/patchelf-0.15.2'
       > make[2]: Nothing to be done for 'install-exec-am'.
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/mkdir -p '/nix/store/fd4fh6ihj64j12j3zwyg0lg04swrwwcd-patchelf-0.15.2/share/doc/patchelf'
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/mkdir -p '/nix/store/fd4fh6ihj64j12j3zwyg0lg04swrwwcd-patchelf-0.15.2/share/man/man1'
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/install -c -m 644 README.md '/nix/store/fd4fh6ihj64j12j3zwyg0lg04swrwwcd-patchelf-0.15.2/share/doc/patchelf'
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/install -c -m 644 patchelf.1 '/nix/store/fd4fh6ihj64j12j3zwyg0lg04swrwwcd-patchelf-0.15.2/share/man/man1'
       > make[2]: Leaving directory '/build/patchelf-0.15.2'
       > make[1]: Leaving directory '/build/patchelf-0.15.2'
       > Running phase: fixupPhase
       > find: paths must precede expression: ` -printf'
       For full logs, run:
         nix log /nix/store/7bv0bvxrlb1macma4lyzri5hqcd3s4qq-patchelf-0.15.2.drv
error: Cannot build '/nix/store/whqrw9q3mlrbmj5zs6vs4s5y53cbpnyv-mpfr-4.2.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6c26kpgddzj9jjzqkfvy5cnzq1xf3288-mpfr-4.2.2-dev
         /nix/store/83c797ilzb9vlfkxgpkvc3bgp428k356-mpfr-4.2.2
         /nix/store/lazmbzqd8089hvihc6qv3c8ax8d91cp5-mpfr-4.2.2-doc
         /nix/store/yp72qjzvc8xmlpq63znq4a04wqfkz1mr-mpfr-4.2.2-info
       Last 25 log lines:
       > make[2]: Entering directory '/build/mpfr-4.2.2/tune'
       > make[2]: Nothing to be done for 'install-exec-am'.
       > make[2]: Nothing to be done for 'install-data-am'.
       > make[2]: Leaving directory '/build/mpfr-4.2.2/tune'
       > make[1]: Leaving directory '/build/mpfr-4.2.2/tune'
       > Making install in tools/bench
       > make[1]: Entering directory '/build/mpfr-4.2.2/tools/bench'
       > make[2]: Entering directory '/build/mpfr-4.2.2/tools/bench'
       > make[2]: Nothing to be done for 'install-exec-am'.
       > make[2]: Nothing to be done for 'install-data-am'.
       > make[2]: Leaving directory '/build/mpfr-4.2.2/tools/bench'
       > make[1]: Leaving directory '/build/mpfr-4.2.2/tools/bench'
       > make[1]: Entering directory '/build/mpfr-4.2.2'
       > make[2]: Entering directory '/build/mpfr-4.2.2'
       > make[2]: Nothing to be done for 'install-exec-am'.
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/mkdir -p '/nix/store/lazmbzqd8089hvihc6qv3c8ax8d91cp5-mpfr-4.2.2-doc/share/doc/mpfr'
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/mkdir -p '/nix/store/6c26kpgddzj9jjzqkfvy5cnzq1xf3288-mpfr-4.2.2-dev/lib/pkgconfig'
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/install -c -m 644 mpfr.pc '/nix/store/6c26kpgddzj9jjzqkfvy5cnzq1xf3288-mpfr-4.2.2-dev/lib/pkgconfig'
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/mkdir -p '/nix/store/lazmbzqd8089hvihc6qv3c8ax8d91cp5-mpfr-4.2.2-doc/share/doc/mpfr/examples'
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/install -c -m 644  examples/ReadMe examples/can_round.c examples/divworst.c examples/rndo-add.c examples/sample.c examples/threads.c examples/version.c '/nix/store/lazmbzqd8089hvihc6qv3c8ax8d91cp5-mpfr-4.2.2-doc/share/doc/mpfr/examples'
       >  /nix/store/fng7m1m321zqw7rqg5g0x3zxqmv22wxy-coreutils-static-9.11/bin/install -c -m 644  AUTHORS BUGS COPYING COPYING.LESSER NEWS TODO '/nix/store/lazmbzqd8089hvihc6qv3c8ax8d91cp5-mpfr-4.2.2-doc/share/doc/mpfr/.'
       > make[2]: Leaving directory '/build/mpfr-4.2.2'
       > make[1]: Leaving directory '/build/mpfr-4.2.2'
       > Running phase: fixupPhase
       > find: paths must precede expression: ` -printf'
       For full logs, run:
         nix log /nix/store/whqrw9q3mlrbmj5zs6vs4s5y53cbpnyv-mpfr-4.2.2.drv
```
