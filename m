From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdisplay-info: 0.2.0 -> 0.3.0; libdisplay-info_0_2: init
Date: Sat, 25 Oct 2025 06:52:18 +0000
Message-ID: <433259.c3446018257@nixpkgs.nixlore.dev>
In-Reply-To: <433259@nixpkgs.nixlore.dev>
References: <433259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433259#issuecomment-3446018257
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433259`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18799536601

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- castero
- castero.dist (castero.dist.dist)
- cosmic-comp
- cosmic-comp.debug (cosmic-comp.debug.debug)
- niri
- niri.doc (niri.doc.doc)
- stardust-xr-kiara
- weston
- westonLite
- x11docker
- xwayland-run
- xwayland-run.man (xwayland-run.man.man)

  :white_check_mark: 4 packages built:

- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist (python312Packages.qtile-extras.dist.dist)
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist (python313Packages.qtile-extras.dist.dist)

---

Error logs: `x86_64-linux`

castero
<pre>  File &quot;/nix/store/n6xnqss4kin7a5l829i3m25bzaz2ghd4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/n6xnqss4kin7a5l829i3m25bzaz2ghd4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/n6xnqss4kin7a5l829i3m25bzaz2ghd4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/n6xnqss4kin7a5l829i3m25bzaz2ghd4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/n6xnqss4kin7a5l829i3m25bzaz2ghd4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/n6xnqss4kin7a5l829i3m25bzaz2ghd4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/n6xnqss4kin7a5l829i3m25bzaz2ghd4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/n6xnqss4kin7a5l829i3m25bzaz2ghd4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 19)
/nix/store/44nfmrh2ny1csdk0z2xz3lj1s83l6aj6-pytest-check-hook/nix-support/setup-hook: line 23:   315 Segmentation fault         (core dumped) /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

cosmic-comp
<pre>      - /nix/store/psd6a1kxjs4xyrqxy623s2948k0y5ash-libxau-1.0.12-dev/lib/pkgconfig
      - /nix/store/mq0lwzxs972sldhnplpdqa35638kdba8-libxfixes-6.0.2-dev/lib/pkgconfig
      - /nix/store/27czksni7m3kji791lvfdl40n99f71q8-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/465lj8xn3vp4xfand16iqlwx1kqgc4id-wayland-1.24.0-dev/lib/pkgconfig
      - /nix/store/szq0xnk6r3wnq1j9xl77vbxsc4xi87wb-vulkan-loader-1.4.328.0-dev/lib/pkgconfig
      - /nix/store/1xrw6b6j1hfh9rmvjgrs8dsr6syh91nx-libdisplay-info-0.3.0/lib/pkgconfig
      - /nix/store/1i90vxb1qizk37bjarnw8i2747hyzi87-mesa-libgbm-25.1.0/lib/pkgconfig
      - /nix/store/qy6wc8j2pnsi5hp7h8xrjy85a6fzs47d-libdrm-2.4.126-dev/lib/pkgconfig
      - /nix/store/9s4nkf07fcl0rbc4d36lda3b877cjc9w-libinput-1.29.1-dev/lib/pkgconfig
      - /nix/store/fsbwpgmwyxaaam789r85qqqxqqh7agy1-systemd-minimal-libs-258-dev/lib/pkgconfig
      - /nix/store/fsbwpgmwyxaaam789r85qqqxqqh7agy1-systemd-minimal-libs-258-dev/share/pkgconfig
      - /nix/store/zx88hmmi1an1gfyrfbzm4ga77qii30d5-pixman-0.46.4/lib/pkgconfig
      - /nix/store/645hb6fgpzhcbcbda0cmrmy5qx3mx22j-seatd-0.9.1-dev/lib/pkgconfig
      - /nix/store/31x2j1zsjl2cyq6vx9bvfc1y5169ql21-systemd-258-dev/lib/pkgconfig
      - /nix/store/31x2j1zsjl2cyq6vx9bvfc1y5169ql21-systemd-258-dev/share/pkgconfig

  HINT: you may need to install a package such as libdisplay-info, libdisplay-info-dev or libdisplay-info-devel.
  )
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

niri
<pre>      - /nix/store/xgc6bxmjmsw5qd8yfr22cqc8x215j8cs-libxrender-0.9.12-dev/lib/pkgconfig
      - /nix/store/20q72vi8wdb7j6p9sdnpi32477j6nv2z-libx11-1.8.12-dev/lib/pkgconfig
      - /nix/store/27czksni7m3kji791lvfdl40n99f71q8-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/lib/pkgconfig
      - /nix/store/z0hijbjl01x3xwqwmabddhj7l9nm7zy5-libffi-3.5.2-dev/lib/pkgconfig
      - /nix/store/izaxd55idp7vqyxsw8kci0y4d12zbc7h-harfbuzz-12.1.0-dev/lib/pkgconfig
      - /nix/store/xpwg3r0dcmn431h2ms1j0zq66ag3qsb7-graphite2-1.3.14-dev/lib/pkgconfig
      - /nix/store/y2kz6kw58c3hdya6h7xx308v3vj2p023-libxft-2.3.9-dev/lib/pkgconfig
      - /nix/store/645hb6fgpzhcbcbda0cmrmy5qx3mx22j-seatd-0.9.1-dev/lib/pkgconfig
      - /nix/store/465lj8xn3vp4xfand16iqlwx1kqgc4id-wayland-1.24.0-dev/lib/pkgconfig
      - /nix/store/n90ph158nyi3m13ckawyall5sxylmmgd-dbus-1.14.10-dev/lib/pkgconfig
      - /nix/store/dhbbj5vc315ryrbq8vakb9sr4c8cb7jb-expat-2.7.3-dev/lib/pkgconfig
      - /nix/store/zk8qw4nhghcqmmi9ndm6h9243k25n6wv-pipewire-1.4.9-dev/lib/pkgconfig
      - /nix/store/31x2j1zsjl2cyq6vx9bvfc1y5169ql21-systemd-258-dev/lib/pkgconfig
      - /nix/store/31x2j1zsjl2cyq6vx9bvfc1y5169ql21-systemd-258-dev/share/pkgconfig

  HINT: you may need to install a package such as libdisplay-info, libdisplay-info-dev or libdisplay-info-devel.
  )
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

weston
<pre>Run-time dependency libjpeg found: YES 3.1.2
Run-time dependency libwebp found: YES 1.6.0
Run-time dependency gbm found: YES 25.1.0
Run-time dependency pam found: YES 1.7.1
Run-time dependency libseat found: YES 0.9.1
Run-time dependency libudev found: YES 258
Checking for function &quot;cmsGetToneCurveSegment&quot; with dependency lcms2: YES
Dependency egl found: YES 1.5 (cached)
Run-time dependency glesv2 found: YES 3.2
Dependency libdisplay-info found: NO. Found 0.3.0 but need: &#x27;&lt; 0.3.0&#x27; ; matched: &#x27;&gt;= 0.1.1&#x27;
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency libdisplay-info found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency libdisplay-info
ERROR: Subproject display-info is buildable: NO
Message: Required by DRM-backend.

libweston/backend-drm/meson.build:5:22: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/weston-14.0.1/build/meson-logs/meson-log.txt</pre>

westonLite
<pre>Run-time dependency cairo found: YES 1.18.4
Run-time dependency libpng found: YES 1.6.50
Run-time dependency pango found: NO (tried pkgconfig and cmake)
Run-time dependency pangocairo found: NO (tried pkgconfig and cmake)
Run-time dependency fontconfig found: YES 2.17.1
Run-time dependency glib-2.0 found: YES 2.84.4
Run-time dependency gbm found: YES 25.1.0
Run-time dependency libseat found: YES 0.9.1
Run-time dependency libudev found: YES 258
Dependency egl found: YES 1.5 (cached)
Run-time dependency glesv2 found: YES 3.2
Dependency libdisplay-info found: NO. Found 0.3.0 but need: &#x27;&lt; 0.3.0&#x27; ; matched: &#x27;&gt;= 0.1.1&#x27;
Run-time dependency libdisplay-info found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency libdisplay-info
ERROR: Subproject display-info is buildable: NO
Message: Required by DRM-backend.

libweston/backend-drm/meson.build:5:22: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/weston-14.0.1/build/meson-logs/meson-log.txt</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- castero
- castero.dist (castero.dist.dist)
- cosmic-comp
- cosmic-comp.debug (cosmic-comp.debug.debug)
- niri
- niri.doc (niri.doc.doc)
- stardust-xr-kiara
- weston
- westonLite
- x11docker
- xwayland-run
- xwayland-run.man (xwayland-run.man.man)

  :white_check_mark: 4 packages built:

- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist (python312Packages.qtile-extras.dist.dist)
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist (python313Packages.qtile-extras.dist.dist)

---

Error logs: `aarch64-linux`

castero
<pre>  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 19)
/nix/store/ypaywzh12y8x2w4v1vsqd3w13vfz260q-pytest-check-hook/nix-support/setup-hook: line 23:   315 Segmentation fault         (core dumped) /nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

cosmic-comp
<pre>      - /nix/store/jilhraq4m90nhdaj4bp9shb7haipidpb-libxau-1.0.12-dev/lib/pkgconfig
      - /nix/store/a04l0jyhfl9hbplfdcb1nqn9pmq7yhxk-libxfixes-6.0.2-dev/lib/pkgconfig
      - /nix/store/vbikh53xidbdjjbi8xib3xf6cqkj1r9i-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/7gmhhcdckmcgf4pri1s2n2wlczcqsv58-wayland-1.24.0-dev/lib/pkgconfig
      - /nix/store/8sq6109n1zwdfziiy1rc08myzf3h2nhf-vulkan-loader-1.4.328.0-dev/lib/pkgconfig
      - /nix/store/b8szy8gzm70m9sf53cwf8anmbnb044m7-libdisplay-info-0.3.0/lib/pkgconfig
      - /nix/store/alb820wqbdbwxi5xqya9wlqdjswkbgk9-mesa-libgbm-25.1.0/lib/pkgconfig
      - /nix/store/qj39gl7ayhraazdzfd5jqwpf1wz9kjlj-libdrm-2.4.126-dev/lib/pkgconfig
      - /nix/store/zj2lyrri9my79ngkj0wajcqp6lgv9963-libinput-1.29.1-dev/lib/pkgconfig
      - /nix/store/ww9yzjz34xk9ypb1q48iyn3wfpbniash-systemd-minimal-libs-258-dev/lib/pkgconfig
      - /nix/store/ww9yzjz34xk9ypb1q48iyn3wfpbniash-systemd-minimal-libs-258-dev/share/pkgconfig
      - /nix/store/gqjlvq6ylfkd71q888fp3kxhqxh4dkgw-pixman-0.46.4/lib/pkgconfig
      - /nix/store/lf8r3zygclzs1w5kq6hvhvylqkhmvhyb-seatd-0.9.1-dev/lib/pkgconfig
      - /nix/store/si7sm3sv8fh196lgbc3iy6829jkd9yjz-systemd-258-dev/lib/pkgconfig
      - /nix/store/si7sm3sv8fh196lgbc3iy6829jkd9yjz-systemd-258-dev/share/pkgconfig

  HINT: you may need to install a package such as libdisplay-info, libdisplay-info-dev or libdisplay-info-devel.
  )
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

niri
<pre>      - /nix/store/9jilcynjx8z55msrpa5csbk9k0d79nck-libxrender-0.9.12-dev/lib/pkgconfig
      - /nix/store/clmxrr73vj8vpz5i1lqvffdmz3b4vpnx-libx11-1.8.12-dev/lib/pkgconfig
      - /nix/store/vbikh53xidbdjjbi8xib3xf6cqkj1r9i-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/40aa0k987cnm1wnwd3yzddq0zw91vgri-glib-2.84.4-dev/lib/pkgconfig
      - /nix/store/b5g9cmbqlrqp7glr1zviwzh0khjbgh4v-libffi-3.5.2-dev/lib/pkgconfig
      - /nix/store/0qdig1lmsn7cv8f9mbjh7pha82v2hlsl-harfbuzz-12.1.0-dev/lib/pkgconfig
      - /nix/store/djy4fjfh893g3bms9pd4xyhn6jikbqyx-graphite2-1.3.14-dev/lib/pkgconfig
      - /nix/store/wd78r4lzy36nihlzl6zwqv0law9iy5n6-libxft-2.3.9-dev/lib/pkgconfig
      - /nix/store/lf8r3zygclzs1w5kq6hvhvylqkhmvhyb-seatd-0.9.1-dev/lib/pkgconfig
      - /nix/store/7gmhhcdckmcgf4pri1s2n2wlczcqsv58-wayland-1.24.0-dev/lib/pkgconfig
      - /nix/store/bm3kwc1d33sw0dv99wlrpdibss4jb0w7-dbus-1.14.10-dev/lib/pkgconfig
      - /nix/store/a0j3a3fz3gd85a6ndjilrxnjvwdvgwm6-expat-2.7.3-dev/lib/pkgconfig
      - /nix/store/b3wngqsn9gnz709995gyjr94jwnkiblr-pipewire-1.4.9-dev/lib/pkgconfig
      - /nix/store/si7sm3sv8fh196lgbc3iy6829jkd9yjz-systemd-258-dev/lib/pkgconfig
      - /nix/store/si7sm3sv8fh196lgbc3iy6829jkd9yjz-systemd-258-dev/share/pkgconfig

  HINT: you may need to install a package such as libdisplay-info, libdisplay-info-dev or libdisplay-info-devel.
  )
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

weston
<pre>Run-time dependency libjpeg found: YES 3.1.2
Run-time dependency libwebp found: YES 1.6.0
Run-time dependency gbm found: YES 25.1.0
Run-time dependency pam found: YES 1.7.1
Run-time dependency libseat found: YES 0.9.1
Run-time dependency libudev found: YES 258
Checking for function &quot;cmsGetToneCurveSegment&quot; with dependency lcms2: YES
Dependency egl found: YES 1.5 (cached)
Run-time dependency glesv2 found: YES 3.2
Dependency libdisplay-info found: NO. Found 0.3.0 but need: &#x27;&lt; 0.3.0&#x27; ; matched: &#x27;&gt;= 0.1.1&#x27;
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency libdisplay-info found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency libdisplay-info
ERROR: Subproject display-info is buildable: NO
Message: Required by DRM-backend.

libweston/backend-drm/meson.build:5:22: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/weston-14.0.1/build/meson-logs/meson-log.txt</pre>

westonLite
<pre>Run-time dependency cairo found: YES 1.18.4
Run-time dependency libpng found: YES 1.6.50
Run-time dependency pango found: NO (tried pkgconfig and cmake)
Run-time dependency pangocairo found: NO (tried pkgconfig and cmake)
Run-time dependency fontconfig found: YES 2.17.1
Run-time dependency glib-2.0 found: YES 2.84.4
Run-time dependency gbm found: YES 25.1.0
Run-time dependency libseat found: YES 0.9.1
Run-time dependency libudev found: YES 258
Dependency egl found: YES 1.5 (cached)
Run-time dependency glesv2 found: YES 3.2
Dependency libdisplay-info found: NO. Found 0.3.0 but need: &#x27;&lt; 0.3.0&#x27; ; matched: &#x27;&gt;= 0.1.1&#x27;
Run-time dependency libdisplay-info found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency libdisplay-info
ERROR: Subproject display-info is buildable: NO
Message: Required by DRM-backend.

libweston/backend-drm/meson.build:5:22: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/weston-14.0.1/build/meson-logs/meson-log.txt</pre>
