From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Wed, 03 Jun 2026 08:52:21 +0000
Message-ID: <519077.c4610637767@nixpkgs.nixlore.dev>
In-Reply-To: <519077@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#issuecomment-4610637767
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519077`
Commit: `06ffdc67f8bccf9914bac994eb631ea7a10c7f99`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ut2004 (ut2004Packages.game)

  :white_check_mark: 2 packages built:

- ut2004Packages.data
- ut2004Packages.image

---

ut2004
<pre>skipping /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/System/XInterface.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/System/UWeb.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/System/Fire.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/System/Editor.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/System/IpDrv.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/System/Core.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/System/XGame.so because its architecture (x64) differs from target (AArch64)
auto-patchelf: 10 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libGLES_CM.so.1 wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
error: auto-patchelf could not satisfy dependency libsndio.so.7 wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
error: auto-patchelf could not satisfy dependency libvulkan.so.1 wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
error: auto-patchelf could not satisfy dependency libvulkan.so.1 wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
error: auto-patchelf could not satisfy dependency libvulkan.so.1 wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
error: auto-patchelf could not satisfy dependency libfribidi.so.0 wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
error: auto-patchelf could not satisfy dependency libthai.so.0 wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
error: auto-patchelf could not satisfy dependency liburing-ffi.so.2 wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
error: auto-patchelf could not satisfy dependency libsteam_api.so wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
error: auto-patchelf could not satisfy dependency libvulkan.so.1 wanted by /nix/store/nayaqanmb2k0ki3glkzs1s9b1r9qfdfs-ut2004-3374-preview-17/opt/ut2004/SystemARM64/libSDL3.so.0.4.2
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
