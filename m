From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlterm: force c17 on gcc to fix build with gcc15
Date: Sun, 04 Jan 2026 14:13:36 +0000
Message-ID: <476413.c3708122231@nixpkgs.nixlore.dev>
In-Reply-To: <476413@nixpkgs.nixlore.dev>
References: <476413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476413#issuecomment-3708122231
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476413`
Commit: [`16eff406bcb932e25e7ac71aec808b7e47197291`](https://github.com/NixOS/nixpkgs/commit/16eff406bcb932e25e7ac71aec808b7e47197291) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16eff406bcb932e25e7ac71aec808b7e47197291..pull/476413/head))
Merge: [`4a42fe4760be7a9ce53abf804f64e066f85906ed`](https://github.com/NixOS/nixpkgs/commit/4a42fe4760be7a9ce53abf804f64e066f85906ed)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20693983991

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mlterm
- mlterm-wayland

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mlterm
- mlterm-wayland

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mlterm (mlterm-wayland)

---

Error logs: `x86_64-darwin`

mlterm
<pre>      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_loader_write&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new_from_data&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new_from_file&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new_from_stream&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_save&quot;, referenced from:
      _main in gdk-pixbuf.o
  &quot;_gdk_pixbuf_scale_simple&quot;, referenced from:
      _main in gdk-pixbuf.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:67: mlimgloader] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-43642-3842805224/source/tool/mlimgloader&#x27;
make: *** [Makefile:8: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mlterm (mlterm-wayland)

---

Error logs: `aarch64-darwin`

mlterm
<pre>      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_loader_write&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new_from_data&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new_from_file&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new_from_stream&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_save&quot;, referenced from:
      _main in gdk-pixbuf.o
  &quot;_gdk_pixbuf_scale_simple&quot;, referenced from:
      _main in gdk-pixbuf.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:67: mlimgloader] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-20332-3827296072/source/tool/mlimgloader&#x27;
make: *** [Makefile:8: all] Error 2</pre>
