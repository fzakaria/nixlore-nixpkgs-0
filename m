From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 31.1.0 -> 31.1.1
Date: Fri, 18 Jul 2025 20:47:14 +0000
Message-ID: <426305.c3090682333@nixpkgs.nixlore.dev>
In-Reply-To: <426305@nixpkgs.nixlore.dev>
References: <426305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426305#issuecomment-3090682333
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426305`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16379362995

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426305-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/rxy85r2glbmdyz78jmpfj88d90jz8nlj-advanced-scene-switcher-1.30.2 \
  /nix/store/lq7jjixd1s17gx20b3cavxfa60ddvify-distroav-6.1.1 \
  /nix/store/z005ypl9dqhl4r31c891zvz4c6mj1pl8-droidcam-obs-2.4.0 \
  /nix/store/kzkk4kgzffgs3dir59am0r928c9g07sm-obs-input-overlay-5.0.6 \
  /nix/store/59cvr782gx740fdzf7m2xc3fm7c5n4dj-looking-glass-obs-B7 \
  /nix/store/8n2za9362y3czssdfb9iymcki8bx7ks7-obs-3d-effect-0.1.4 \
  /nix/store/pqn23jcphgn7h1fmp2bcy8jfvd0yawgf-obs-advanced-masks-1.1.0 \
  /nix/store/nzqjj3wp1i6mg8cz5y7il68lbwqm99jk-obs-backgroundremoval-1.1.13 \
  /nix/store/i91a8yb90k5w9hn6qd8gdm1i1zw6p4z1-obs-browser-transition-0.1.3 \
  /nix/store/zmd1j44qp5bxmnbg4smvydlvk2xh5wyw-obs-color-monitor-0.9.3 \
  /nix/store/5i1xknxclsayfxk6bzq9w8sk228s4i8q-obs-command-source-0.5.0 \
  /nix/store/9kdmajmwi9kivkx3948q4xq7ycqfd8g5-obs-composite-blur-1.5.1 \
  /nix/store/iqwcdqskgwhgna8lf8m9p4qxz5yzq1y3-obs-dir-watch-media-0.7.0 \
  /nix/store/h0csa4srjxsz9py8013l5dr3zqx8lid7-obs-dvd-screensaver-0.1.0 \
  /nix/store/hy3r2hvjyk1nm4dli7ddgsjvbn9qwn8x-obs-freeze-filter-0.3.5 \
  /nix/store/q1x8z590cpnpmv8gqb9ndn6bj11nf1f6-obs-gradient-source-0.3.2 \
  /nix/store/h6ha0p4563gmp5rgn4548z0dw1szi8h9-obs-gstreamer-0.4.1 \
  /nix/store/yjyj1w27fjxwajf4w1fa355flz7hfjhc-obs-hyperion-1.0.2 \
  /nix/store/jya5fai76g8sjr4kl4izsjkgp7j7vyhm-obs-livesplit-one-0.4.1 \
  /nix/store/891zcxfig0b8zag6glp3h9p250adf9r2-obs-markdown-0.2.7 \
  /nix/store/rzn6wr3nr7l5y7zfsj1w6zq3phnlnb54-obs-media-controls-0.4.1 \
  /nix/store/376sfxxpdqpnygqqndvvqzwndjzw93kl-obs-move-transition-3.1.5 \
  /nix/store/i3xirrlhbh7jwvahzrafdygagylih1ka-obs-multi-rtmp-0.6.0.1 \
  /nix/store/z406plvrli51ifjjhg2cchhnzm7p5w4q-obs-mute-filter-0.3.0 \
  /nix/store/l4v9vzyw5lq2swkcvmwf8x19n9aw4zk7-obs-noise-1.0.0 \
  /nix/store/4d7wqzq598hby83ycsf3y8z7r7002xqi-obs-pipewire-audio-capture-1.2.0 \
  /nix/store/q0khy3jhlcdy13cya4aq3dzi0ix8adfp-obs-recursion-effect-0.1.0 \
  /nix/store/2053sk9ssbvkc3bgnykllch10zv62jd9-obs-replay-source-1.8.1 \
  /nix/store/6fvvvcmazd3jhlsrn8694f03cx3dx5ws-obs-retro-effects-1.0.0 \
  /nix/store/9ncnsy6v4q4nrw4x7x1bzc4hnpwm4bgj-obs-rgb-levels-1.0.3 \
  /nix/store/zwg6sk67ic2gphhwqsyzngckhgm6vg7g-obs-scale-to-sound-1.2.4 \
  /nix/store/2h4z57pns3bvwh9x8al534qjvm7x6sfz-obs-scene-as-transition-1.1.1 \
  /nix/store/d9b0kyccpi0qrwp4q8bvk512c5r4hwi5-obs-shaderfilter-2.5.1 \
  /nix/store/9cwhik6vqyk0k0j899jir9rafvbdk0zf-obs-source-clone-0.1.5 \
  /nix/store/yn36n0xqrmi8q5kr7y5b5278xarghhf1-obs-source-record-0.4.6 \
  /nix/store/z2fzjw0npllywlr99cpgc3190vsp661s-obs-source-switcher-0.4.3 \
  /nix/store/fwbbf35x916fs4nnpg0gbrilg1zr6slf-obs-stroke-glow-shadow-v1.5.2 \
  /nix/store/0lxqwnic3rrcsvgbrk16mysiwiyqqkg0-obs-teleport-0.7.4 \
  /nix/store/ln290y9b0jvrnvm2vbjng2p3z9wb1xi5-obs-text-pthread-2.0.5 \
  /nix/store/wz7qx8fvf016z738siwzqwchgdkgijn1-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/a7dib99bdxkbqyvh5qw8zkns4d2gfzjp-obs-tuna-1.9.10 \
  /nix/store/1nzfhdy809sr4xs6ibhnbwqjq9l22rs7-obs-urlsource-0.3.7 \
  /nix/store/99pg7d6r6xdmqm83arzwcjl16z584xca-obs-vaapi-0.4.2 \
  /nix/store/f7mf164cs1bqq56d4rpjm8xa2hffz0va-obs-vintage-filter-1.0.0 \
  /nix/store/bl683z2m4yvyav51gn1p3gzlflcvrwx6-obs-vkcapture-1.5.2 \
  /nix/store/46z1rqy8mv77yd8v68l50c7iz3zww06y-obs-vnc-0.6.1 \
  /nix/store/2vsf7zcz4b40brm2rh36akwmh5h2n5l8-obs-webkitgtk-unstable-2023-11-10 \
  /nix/store/555jq433b0c9b99lrksvyzh54jlyqkza-obs-websocket-4.9.1-compat \
  /nix/store/6sb6m777r9jx4ha0xjfddik2rgkr8w1k-pixel-art-0.0.4 \
  /nix/store/gq4rk0037srvlw0bwf8622w4svpcvfk5-waveform-1.8.1 \
  /nix/store/nlx1b33bsz42czflgwcmxvyv0gyimz8k-wlrobs-unstable-2024-12-24 \
  /nix/store/d2ir8hpixxmpa3ikldb33pr8kpzpp4lz-obs-studio-31.1.1 \
  /nix/store/sgjjx6rw75r0kgf9blrzn33nz4nql1pn-obs-studio-31.1.1-debug
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426305-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/cln8l1x98d6davkvjw81v9f19j9w892h-obs-studio-31.1.1 \
  /nix/store/q90cygkagj4m9y5q7kkf1ghfcrkkf7sh-advanced-scene-switcher-1.30.2 \
  /nix/store/ncvw0l538w1sib2dmzxzpd0zqx4ks03l-distroav-6.1.1 \
  /nix/store/b1p8wwamcqwh8zd41kvc4133lnif7zj1-droidcam-obs-2.4.0 \
  /nix/store/aajls9z0is68wpcmjn1xg1bw2anavfml-obs-advanced-masks-1.1.0 \
  /nix/store/0fj79m0ka6276cbr60l73ajcxna3jr0j-obs-browser-transition-0.1.3 \
  /nix/store/piysqigixn5vd5i92sigf7sgpjrz45bj-obs-color-monitor-0.9.3 \
  /nix/store/pzxlqbqi72y6crgka1dv1mlfqf4ns2c1-obs-composite-blur-1.5.1 \
  /nix/store/1hr43gygdh86qfmxi5dhdyldc7v5cq2j-obs-dvd-screensaver-0.1.0 \
  /nix/store/q7kdahqrwc2xfm7bzb7a3kpx5vcg1g36-obs-freeze-filter-0.3.5 \
  /nix/store/i1x6m1q09zpln1bp8nf8x1jx70g4k5qr-obs-gstreamer-0.4.1 \
  /nix/store/vbirfa1ypx8krn20jd6z74hi8rsais4k-obs-livesplit-one-0.4.1 \
  /nix/store/fda4nplx6kg6c4yd18df969rn0f7gbw3-obs-media-controls-0.4.1 \
  /nix/store/4ll8kqvq8hii8b614wg1hjac0ab9wz31-obs-recursion-effect-0.1.0 \
  /nix/store/66x7aflgaya4cz1hrda9i4pb345pc5nh-obs-replay-source-1.8.1 \
  /nix/store/nrf4zl50nwscyarl290ncmp2vrngs7v8-obs-source-clone-0.1.5 \
  /nix/store/6p4ynr47hxlk71f4gbd374d1rn6i78dh-obs-teleport-0.7.4 \
  /nix/store/hjx0jl9zssn2hlb8hbg01hn08yl5vz20-obs-tuna-1.9.10 \
  /nix/store/8h32a50hnlk4sakf65z5cg1bfkhvr761-obs-vkcapture-1.5.2 \
  /nix/store/dwgp9q9qyj4vmfbx6hfv7f40y9kyald3-obs-vnc-0.6.1 \
  /nix/store/ynf7iknc1kl18zyj2jaiv4zrp92hbwfp-obs-webkitgtk-unstable-2023-11-10 \
  /nix/store/jvslxydlgkw2l8g84h0632hnppc1awjj-wlrobs-unstable-2024-12-24 \
  /nix/store/g6mpnpb0v75l5qnmjgxp0n7wpdjfs4vi-obs-studio-31.1.1-debug
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-vertical-canvas

  :white_check_mark: 53 packages built:

- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-urlsource
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-webkitgtk
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio.debug

---

Error logs: `x86_64-linux`

obs-studio-plugins.obs-aitum-multistream
<pre>[ 36%] Building CXX object CMakeFiles/aitum-multistream.dir/config-dialog.cpp.o
[ 45%] Building CXX object CMakeFiles/aitum-multistream.dir/config-utils.cpp.o
[ 54%] Building CXX object CMakeFiles/aitum-multistream.dir/output-dialog.cpp.o
[ 63%] Building CXX object CMakeFiles/aitum-multistream.dir/stream-key-input.cpp.o
[ 72%] Building CXX object CMakeFiles/aitum-multistream.dir/multistream.cpp.o
[ 81%] Building C object CMakeFiles/aitum-multistream.dir/file-updater.c.o
In file included from /build/source/file-updater.c:2:
In function 'do_http_request',
    inlined from 'single_file_thread' at /build/source/file-updater.c:129:7:
/build/source/file-updater.c:86:9: error: call to '_curl_easy_setopt_err_long' declared with attribute warning: curl_easy_setopt expects a long argument [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattribute-warning-Werror=attribute-warning8;;]
   86 |         curl_easy_setopt(info->curl, CURLOPT_FAILONERROR, true);
      |         ^~~~~~~~~~~~~~~~
/build/source/file-updater.c:87:9: error: call to '_curl_easy_setopt_err_long' declared with attribute warning: curl_easy_setopt expects a long argument [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattribute-warning-Werror=attribute-warning8;;]
   87 |         curl_easy_setopt(info->curl, CURLOPT_NOSIGNAL, 1);
      |         ^~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/aitum-multistream.dir/build.make:181: CMakeFiles/aitum-multistream.dir/file-updater.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/aitum-multistream.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-vertical-canvas
<pre>                 from /build/source/config-dialog.hpp:3,
                 from /build/source/config-dialog.cpp:1:
/nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/include/QtWidgets/qcheckbox.h:41:10: note: declared here
   41 |     void stateChanged(int);
      |          ^~~~~~~~~~~~
/build/source/config-dialog.cpp:611:47: warning: 'void QCheckBox::stateChanged(int)' is deprecated: Use checkStateChanged() instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  611 |         connect(recordingUseMain, &QCheckBox::stateChanged, [this, recordingAdvancedLayout] {
      |                                               ^~~~~~~~~~~~
/nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/include/QtWidgets/qcheckbox.h:41:10: note: declared here
   41 |     void stateChanged(int);
      |          ^~~~~~~~~~~~
/build/source/config-dialog.cpp: In member function 'void OBSBasicSettings::AddProperty(obs_property_t*, obs_data_t*, QFormLayout*, std::map<obs_property*, QWidget*>*)':
/build/source/config-dialog.cpp:1441:45: warning: 'void QCheckBox::stateChanged(int)' is deprecated: Use checkStateChanged() instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 1441 |                 connect(widget, &QCheckBox::stateChanged, [this, property, settings, widget, widgets, layout] {
      |                                             ^~~~~~~~~~~~
/nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/include/QtWidgets/qcheckbox.h:41:10: note: declared here
   41 |     void stateChanged(int);
      |          ^~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/vertical-canvas.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :white_check_mark: 23 packages built:

- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-webkitgtk
- obs-studio-plugins.wlrobs
- obs-studio.debug

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
