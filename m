From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 6.3.6 -> 6.4.3
Date: Sat, 02 May 2026 12:19:41 +0000
Message-ID: <515827.c4363764526@nixpkgs.nixlore.dev>
In-Reply-To: <515827@nixpkgs.nixlore.dev>
References: <515827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515827#issuecomment-4363764526
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515827`
Commit: [`b7582dc2d7c55f7fa0c2eecba812c361355a6c5e`](https://github.com/NixOS/nixpkgs/commit/b7582dc2d7c55f7fa0c2eecba812c361355a6c5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7582dc2d7c55f7fa0c2eecba812c361355a6c5e..pull/515827/head))
Merge: [`af585244725bd09829437a849777de234ceb3a51`](https://github.com/NixOS/nixpkgs/commit/af585244725bd09829437a849777de234ceb3a51)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25251552666

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515827-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wlv2xhnsr40zpxm17kmbibnp97hmk1fl-x11docker-7.8.0 \
  /nix/store/78w4b70aprs86wa4mh3g3mnzvwby5fkq-xpra-6.4.3 \
  /nix/store/pblgslnjil193qmysmnnk5k4xdyi1afp-xpra-6.4.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515827-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ddfd8kmv50an48mbxswz0qav4hszaq68-x11docker-7.8.0 \
  /nix/store/lvgrsqnby8298xv7c8yklgh55gc24g6i-xpra-6.4.3 \
  /nix/store/pr1yaxzykb5mz0rldff4535wzk9bifz5-xpra-6.4.3-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 3 packages built:

- x11docker
- xpra
- xpra.dist

---

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>
/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/RGBA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 3 packages built:

- x11docker
- xpra
- xpra.dist

---

Error logs: `aarch64-linux`

xpraWithNvenc
<pre>
/nix/store/qkmcrkn6shfg8jn7d6ifsl9piybr4ffk-glibc-2.42-61-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/qkmcrkn6shfg8jn7d6ifsl9piybr4ffk-glibc-2.42-61-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/qkmcrkn6shfg8jn7d6ifsl9piybr4ffk-glibc-2.42-61-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/qkmcrkn6shfg8jn7d6ifsl9piybr4ffk-glibc-2.42-61-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/qkmcrkn6shfg8jn7d6ifsl9piybr4ffk-glibc-2.42-61-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/qkmcrkn6shfg8jn7d6ifsl9piybr4ffk-glibc-2.42-61-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/qkmcrkn6shfg8jn7d6ifsl9piybr4ffk-glibc-2.42-61-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/qkmcrkn6shfg8jn7d6ifsl9piybr4ffk-glibc-2.42-61-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/XRGB_to_NV12.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
