From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sabaki: init at 0.60.2
Date: Fri, 04 Dec 2026 01:14:21 +0000
Message-ID: <574987.r6181497262@nixpkgs.nixlore.dev>
In-Reply-To: <574987@nixpkgs.nixlore.dev>
References: <574987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574987#pullrequestreview-6181497262
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds but doesn't run and hangs after displaying the errors below

`x86_64-linux`
```
$ ./result/bin/sabaki 
MESA-LOADER: failed to open dri: /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/4pagimvxqnx65d4ac72jyvzmq56yj3wy-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/4pagimvxqnx65d4ac72jyvzmq56yj3wy-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/4pagimvxqnx65d4ac72jyvzmq56yj3wy-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 19: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 20: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 23: invalid constant used : monospace
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 42: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 43: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 46: invalid constant used : sans-serif
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 68: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 69: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 72: invalid constant used : serif
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 88: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 89: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 92: invalid constant used : emoji
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 108: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 109: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 112: invalid constant used : math
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 120: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 121: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 124: invalid constant used : system-ui
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 132: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 133: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 136: invalid constant used : cursive
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 144: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 145: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 148: invalid constant used : fantasy
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 156: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 157: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 160: invalid constant used : ui-sans-serif
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 168: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 169: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 172: invalid constant used : ui-serif
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 180: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 181: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 184: invalid constant used : ui-monospace
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 192: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 193: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 196: invalid constant used : ui-rounded
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 204: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 205: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 208: invalid constant used : fangsong
Fontconfig warning: "/etc/fonts/conf.d/48-spacing.conf", line 14: invalid constant used : monospace
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 10: invalid constant used : serif
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 18: invalid constant used : sans-serif
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 26: invalid constant used : monospace
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 34: invalid constant used : emoji
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 42: invalid constant used : math
MESA-LOADER: failed to open dri: /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/4pagimvxqnx65d4ac72jyvzmq56yj3wy-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/4pagimvxqnx65d4ac72jyvzmq56yj3wy-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
[1265859:1204/011304.253376:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[1265859:1204/011304.254729:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[1265859:1204/011304.254781:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[1265859:1204/011304.254887:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[1265859:1204/011304.254934:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[1265859:1204/011304.255010:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[1265859:1204/011304.255053:ERROR:ui/gl/gl_display.cc:673] Initialization of all EGL display types failed.
[1265859:1204/011304.255106:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[1265859:1204/011304.299760:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[1265859:1204/011304.299931:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[1265859:1204/011304.299997:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[1265859:1204/011304.300060:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[1265859:1204/011304.300102:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[1265859:1204/011304.300141:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[1265859:1204/011304.300200:ERROR:ui/gl/gl_display.cc:673] Initialization of all EGL display types failed.
[1265859:1204/011304.300248:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[1265859:1204/011304.301385:ERROR:components/viz/service/main/viz_main_impl.cc:189] Exiting GPU process due to errors during initialization
MESA-LOADER: failed to open dri: /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/4pagimvxqnx65d4ac72jyvzmq56yj3wy-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/4pagimvxqnx65d4ac72jyvzmq56yj3wy-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
```
builds and runs, similar errors but window opens and seems to be working fine

`aarch64-linux`
```
$ ./result/bin/sabaki 
MESA-LOADER: failed to open dri: /nix/store/m8ckqvgrqjipr958qckyvgcgjvfvjz94-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/ip88n6j721iv6v9hzis49xz1s4307z42-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /nix/store/m8ckqvgrqjipr958qckyvgcgjvfvjz94-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/ip88n6j721iv6v9hzis49xz1s4307z42-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 19: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 20: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 23: invalid constant used : monospace
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 42: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 43: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 46: invalid constant used : sans-serif
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 68: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 69: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 72: invalid constant used : serif
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 88: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 89: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 92: invalid constant used : emoji
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 108: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 109: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 112: invalid constant used : math
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 120: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 121: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 124: invalid constant used : system-ui
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 132: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 133: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 136: invalid constant used : cursive
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 144: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 145: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 148: invalid constant used : fantasy
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 156: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 157: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 160: invalid constant used : ui-sans-serif
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 168: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 169: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 172: invalid constant used : ui-serif
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 180: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 181: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 184: invalid constant used : ui-monospace
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 192: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 193: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 196: invalid constant used : ui-rounded
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 204: invalid attribute 'xsi:nil'
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 205: invalid constant used : 
Fontconfig warning: "/etc/fonts/conf.d/48-guessfamily.conf", line 208: invalid constant used : fangsong
Fontconfig warning: "/etc/fonts/conf.d/48-spacing.conf", line 14: invalid constant used : monospace
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 10: invalid constant used : serif
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 18: invalid constant used : sans-serif
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 26: invalid constant used : monospace
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 34: invalid constant used : emoji
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 42: invalid constant used : math
MESA-LOADER: failed to open dri: /nix/store/m8ckqvgrqjipr958qckyvgcgjvfvjz94-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/ip88n6j721iv6v9hzis49xz1s4307z42-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
[849163:1204/021209.799543:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[849163:1204/021209.799663:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[849163:1204/021209.799700:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[849163:1204/021209.799768:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[849163:1204/021209.799797:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[849163:1204/021209.799821:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[849163:1204/021209.799844:ERROR:ui/gl/gl_display.cc:673] Initialization of all EGL display types failed.
[849163:1204/021209.799871:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[849163:1204/021209.816483:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[849163:1204/021209.816563:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[849163:1204/021209.816598:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[849163:1204/021209.816653:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[849163:1204/021209.816683:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[849163:1204/021209.816708:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[849163:1204/021209.816735:ERROR:ui/gl/gl_display.cc:673] Initialization of all EGL display types failed.
[849163:1204/021209.816763:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[849163:1204/021209.817873:ERROR:components/viz/service/main/viz_main_impl.cc:189] Exiting GPU process due to errors during initialization
MESA-LOADER: failed to open dri: /nix/store/m8ckqvgrqjipr958qckyvgcgjvfvjz94-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/ip88n6j721iv6v9hzis49xz1s4307z42-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
[849200:1204/021209.915704:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[849200:1204/021209.915752:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[849200:1204/021209.915767:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[849200:1204/021209.915795:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[849200:1204/021209.915810:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[849200:1204/021209.915822:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[849200:1204/021209.915838:ERROR:ui/gl/gl_display.cc:673] Initialization of all EGL display types failed.
[849200:1204/021209.915851:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[849200:1204/021209.932074:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[849200:1204/021209.932112:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[849200:1204/021209.932125:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[849200:1204/021209.932146:ERROR:ui/gl/angle_platform_impl.cc:47] Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[849200:1204/021209.932161:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[849200:1204/021209.932173:ERROR:ui/gl/gl_display.cc:638] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[849200:1204/021209.932185:ERROR:ui/gl/gl_display.cc:673] Initialization of all EGL display types failed.
[849200:1204/021209.932198:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[849200:1204/021209.932999:ERROR:components/viz/service/main/viz_main_impl.cc:189] Exiting GPU process due to errors during initialization
MESA-LOADER: failed to open dri: /nix/store/m8ckqvgrqjipr958qckyvgcgjvfvjz94-glibc-2.42-61/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/ip88n6j721iv6v9hzis49xz1s4307z42-mesa-26.3.1/lib/libgallium-26.3.1.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
[849127:1204/021214.440831:ERROR:content/browser/browser_main_loop.cc:290] GLib-GObject: ../gobject/gsignal.c:2700: instance '0x2400398800' has no handler with id '9605'
[849127:1204/021216.888010:ERROR:content/browser/browser_main_loop.cc:290] GLib-GObject: ../gobject/gsignal.c:2700: instance '0x2403290040' has no handler with id '9863'
```
not sure is something was fucked on my end on `x86_64-linux`, will try running it once again if I have time tomorrow
