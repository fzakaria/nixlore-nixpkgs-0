From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 1.7.9 -> 1.8.4
Date: Wed, 25 Mar 2026 19:49:26 +0000
Message-ID: <500731.c4129338953@nixpkgs.nixlore.dev>
In-Reply-To: <500731@nixpkgs.nixlore.dev>
References: <500731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500731#issuecomment-4129338953
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500731`
Commit: `ec3699f73c8e1bf5bd938d39ed3543a177d5eb0d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cherry-studio

---

Error logs: `x86_64-linux`

cherry-studio
<pre>    libgcc_s.so.1 -&gt; found: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/jkxfm0gl3gl88l6sxpx9yml40b0bbs7h-cherry-studio-1.8.3/opt/cherry-studio/resources/app.asar.unpacked/node_modules/@napi-rs/canvas-linux-x64-gnu/skia.linux-x64-gnu.node
    libgcc_s.so.1 -&gt; found: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/jkxfm0gl3gl88l6sxpx9yml40b0bbs7h-cherry-studio-1.8.3/opt/cherry-studio/resources/app.asar.unpacked/node_modules/@napi-rs/canvas-linux-x64-musl/skia.linux-x64-musl.node
searching for dependencies of /nix/store/jkxfm0gl3gl88l6sxpx9yml40b0bbs7h-cherry-studio-1.8.3/opt/cherry-studio/resources/app.asar.unpacked/node_modules/selection-hook/build/Release/selection-hook.node
    libstdc++.so.6 -&gt; found: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib:/nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/jkxfm0gl3gl88l6sxpx9yml40b0bbs7h-cherry-studio-1.8.3/opt/cherry-studio/resources/app.asar.unpacked/node_modules/@paymoapp/electron-shutdown-handler/build/Release/PaymoWinShutdownHandler.node
    libstdc++.so.6 -&gt; found: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib:/nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libasound.so.2 wanted by /nix/store/jkxfm0gl3gl88l6sxpx9yml40b0bbs7h-cherry-studio-1.8.3/opt/cherry-studio/resources/app.asar.unpacked/node_modules/@anthropic-ai/claude-agent-sdk/vendor/audio-capture/x64-linux/audio-capture.node
error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/jkxfm0gl3gl88l6sxpx9yml40b0bbs7h-cherry-studio-1.8.3/opt/cherry-studio/resources/app.asar.unpacked/node_modules/@img/sharp-linuxmusl-x64/lib/sharp-linuxmusl-x64.node
error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/jkxfm0gl3gl88l6sxpx9yml40b0bbs7h-cherry-studio-1.8.3/opt/cherry-studio/resources/app.asar.unpacked/node_modules/@img/sharp-libvips-linuxmusl-x64/lib/libvips-cpp.so.8.17.1
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
