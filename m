From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright: 1.60.0 -> 1.61.1
Date: Thu, 02 Jul 2026 17:52:37 +0000
Message-ID: <536618.c4868958252@nixpkgs.nixlore.dev>
In-Reply-To: <536618@nixpkgs.nixlore.dev>
References: <536618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536618#issuecomment-4868958252
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs enchant_2 for webkit: https://github.com/pietdevries94/playwright-web-flake/pull/29
Error with this current branch:
```
error: builder for '/nix/store/jdp7jwzlgn5s4p3k4byd91m1vxj6v5as-playwright-webkit.drv' failed with exit code 1;
       last 25 log lines:
       >     libevent-2.1.so.7 -> found: /nix/store/4c9lbyb7payh9akmia87v38bi82vdidb-libevent-2.1.12/lib
       >     libopus.so.0 -> found: /nix/store/b67f6zkqan5896yv6mdd4wqjzdh7w281-libopus-1.6.1/lib
       >     libfreetype.so.6 -> found: /nix/store/hiy13xbjr54lx4f7nck27jkrgldvhkbq-freetype-2.14.3/lib
       >     libfontconfig.so.1 -> found: /nix/store/mksx1i8qmgxlvxib2myg4d1faz3x7kmx-fontconfig-2.17.1-lib/lib
       >     libepoxy.so.0 -> found: /nix/store/8ygm3rn55rcybnp45wpg6x80ax4ik51r-libepoxy-1.5.10/lib
       >     libwebpmux.so.3 -> found: /nix/store/v9wih82x897jharjsz6xxwl6ccs8f2v1-libwebp-1.6.0/lib
       >     libwebp.so.7 -> found: /nix/store/v9wih82x897jharjsz6xxwl6ccs8f2v1-libwebp-1.6.0/lib
       >     libexpat.so.1 -> found: /nix/store/lawdl6fwyj55dign3dasn96cy1asgags-expat-2.8.1/lib
       >     libharfbuzz.so.0 -> found: /nix/store/49i3fhgpfffwh3xm3j58ma4z7221sqbq-harfbuzz-13.2.1/lib
       >     libjpeg.so.8 -> found: /nix/store/yi5wizqfbrjiyr2zq3vzwm6wwhisnfws-libjpeg-turbo-3.1.4/lib
       >     libpng16.so.16 -> found: /nix/store/yzv7lxhgkiggw4yyh4i4igpi5jc43bhk-libpng-apng-1.6.58/lib
       >     libz.so.1 -> found: /nix/store/dbz6pb9g67kpgpl95k8d85kzpxm1c32p-zlib-1.3.2/lib
       >     libgmodule-2.0.so.0 -> found: /nix/store/7dl2py4dnp4ffj92r1lq0i54ik1v8kzn-glib-2.88.1/lib
       >     libglib-2.0.so.0 -> found: /nix/store/7dl2py4dnp4ffj92r1lq0i54ik1v8kzn-glib-2.88.1/lib
       >     libsoup-3.0.so.0 -> found: /nix/store/jc4y9v7ci45vas65kyl00pzpam3dnbfk-libsoup-3.6.6/lib
       >     libwpe-1.0.so.1 -> found: /nix/store/204n4i7as6x03xhjclzbrd2avfwv5ayn-playwright-webkit/minibrowser-wpe/lib
       >     libgstreamer-1.0.so.0 -> found: /nix/store/zvgn0q1ahbp13cgldwg98hp3r239yvqr-gstreamer-1.26.11/lib
       >     libstdc++.so.6 -> found: /nix/store/hngmi01i8wgi25a0byrxcn4ysz5j79mw-gcc-15.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/7nww4d4yl7jzf66qllvyn61xb21vp7ry-gcc-15.2.0-libgcc/lib
       > setting RPATH to: /nix/store/204n4i7as6x03xhjclzbrd2avfwv5ayn-playwright-webkit/minibrowser-wpe/lib:/nix/store/4c9lbyb7payh9akmia87v38bi82vdidb-libevent-2.1.12/lib:/nix/store/b67f6zkqan5896yv6mdd4wqjzdh7w281-libopus-1.6.1/lib:/nix/store/hiy13xbjr54lx4f7nck27jkrgldvhkbq-freetype-2.14.3/lib:/nix/store/mksx1i8qmgxlvxib2myg4d1faz3x7kmx-fontconfig-2.17.1-lib/lib:/nix/store/8ygm3rn55rcybnp45wpg6x80ax4ik51r-libepoxy-1.5.10/lib:/nix/store/v9wih82x897jharjsz6xxwl6ccs8f2v1-libwebp-1.6.0/lib:/nix/store/lawdl6fwyj55dign3dasn96cy1asgags-expat-2.8.1/lib:/nix/store/49i3fhgpfffwh3xm3j58ma4z7221sqbq-harfbuzz-13.2.1/lib:/nix/store/yi5wizqfbrjiyr2zq3vzwm6wwhisnfws-libjpeg-turbo-3.1.4/lib:/nix/store/yzv7lxhgkiggw4yyh4i4igpi5jc43bhk-libpng-apng-1.6.58/lib:/nix/store/dbz6pb9g67kpgpl95k8d85kzpxm1c32p-zlib-1.3.2/lib:/nix/store/7dl2py4dnp4ffj92r1lq0i54ik1v8kzn-glib-2.88.1/lib:/nix/store/jc4y9v7ci45vas65kyl00pzpam3dnbfk-libsoup-3.6.6/lib:/nix/store/zvgn0q1ahbp13cgldwg98hp3r239yvqr-gstreamer-1.26.11/lib:/nix/store/hngmi01i8wgi25a0byrxcn4ysz5j79mw-gcc-15.2.0-lib/lib:/nix/store/7nww4d4yl7jzf66qllvyn61xb21vp7ry-gcc-15.2.0-libgcc/lib
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libenchant-2.so.2 wanted by /nix/store/204n4i7as6x03xhjclzbrd2avfwv5ayn-playwright-webkit/minibrowser-wpe/lib/libWPEWebKit-2.0.so.1.10.2
       > error: auto-patchelf could not satisfy dependency libenchant-2.so.2 wanted by /nix/store/204n4i7as6x03xhjclzbrd2avfwv5ayn-playwright-webkit/minibrowser-wpe/bin/.MiniBrowser-wrapped
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
              nix log /nix/store/jdp7jwzlgn5s4p3k4byd91m1vxj6v5as-playwright-webkit.drv
error: 1 dependencies of derivation '/nix/store/q1qi1kc0d3f0j9m5ivc6rm87nryykq4y-playwright-browsers.drv' failed to build
```
