From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocenaudio: 3.15.3 -> 3.17.3
Date: Sun, 12 Apr 2026 23:34:32 +0000
Message-ID: <502795.c4232984792@nixpkgs.nixlore.dev>
In-Reply-To: <502795@nixpkgs.nixlore.dev>
References: <502795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502795#issuecomment-4232984792
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502795`
Commit: [`3fa7ed8eb59dc748da59f26d64237d47ef500fd5`](https://github.com/NixOS/nixpkgs/commit/3fa7ed8eb59dc748da59f26d64237d47ef500fd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fa7ed8eb59dc748da59f26d64237d47ef500fd5..pull/502795/head))
Merge: [`28d3a17d765174e6118c9bf70b0311325054f2c5`](https://github.com/NixOS/nixpkgs/commit/28d3a17d765174e6118c9bf70b0311325054f2c5)

Logs: https://github.com/tree-sapii/nixpkgs-review-gha/actions/runs/24319028249

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ocenaudio

---

Error logs: `x86_64-linux`

ocenaudio
<pre>    libasound.so.2 -&gt; found: /nix/store/h91ny64ckdahjmr8gqbskym35q71ph8a-alsa-lib-1.2.15.3/lib
    libpulse.so.0 -&gt; found: /nix/store/8qs5mhyg6abqy924s1g07wddyjjddxiv-libpulseaudio-17.0/lib
    libpulse-simple.so.0 -&gt; found: /nix/store/8qs5mhyg6abqy924s1g07wddyjjddxiv-libpulseaudio-17.0/lib
    libbase.so.3.17 -&gt; found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
    libstdc++.so.6 -&gt; found: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib:/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib:/nix/store/asmzi65xzpjdnjvlyn39xlarp2x6cpj3-libjack2-1.9.22/lib:/nix/store/h91ny64ckdahjmr8gqbskym35q71ph8a-alsa-lib-1.2.15.3/lib:/nix/store/8qs5mhyg6abqy924s1g07wddyjjddxiv-libpulseaudio-17.0/lib:/nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib:/nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib/libqtocennetwork.so.3.17.3
    libqtocencore.so.3.17 -&gt; found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
    libQt6Network.so.6 -&gt; found: /nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib
    libbase.so.3.17 -&gt; found: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib
    libQt6Core.so.6 -&gt; found: /nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib
    libstdc++.so.6 -&gt; found: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib:/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/lib:/nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib:/nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libqtocenai.so.3.15 wanted by /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib/libqtocendemucs.so.3.15.4
error: auto-patchelf could not satisfy dependency libqtocencore.so.3.15 wanted by /nix/store/4w9l8gjpfpjwkz1ag5af23jl748rxj18-ocenaudio-3.17.3/lib/libqtocendemucs.so.3.15.4
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
