From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdash: init at 0-unstable-2023-06-24
Date: Wed, 23 Jul 2025 12:17:55 +0000
Message-ID: <427542.c3107724780@nixpkgs.nixlore.dev>
In-Reply-To: <427542@nixpkgs.nixlore.dev>
References: <427542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427542#issuecomment-3107724780
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427542`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16470198756

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gdash

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gdash

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gdash

---

Error logs: `x86_64-darwin`

gdash
<pre>      SDLOGLScreen::flip() in gdash-ogl.o
  "_glTexEnvi", referenced from:
      SDLOGLScreen::configure_size() in gdash-ogl.o
  "_glTexImage2D", referenced from:
      SDLOGLScreen::flip() in gdash-ogl.o
  "_glTexParameteri", referenced from:
      SDLOGLScreen::set_texture_bilinear(bool) in gdash-ogl.o
      SDLOGLScreen::start_element(_GMarkupParseContext*, char const*, char const**, char const**, void*, _GError**) in gdash-ogl.o
      SDLOGLScreen::configure_size() in gdash-ogl.o
  "_glVertex2f", referenced from:
      SDLOGLScreen::flip() in gdash-ogl.o
  "_glViewport", referenced from:
      SDLOGLScreen::configure_size() in gdash-ogl.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:1129: gdash] Error 1
make[2]: Leaving directory '/nix/build/nix-build-gdash-0-unstable-2023-06-24.drv-0/source/src'
make[1]: *** [Makefile:488: all-recursive] Error 1
make[1]: Leaving directory '/nix/build/nix-build-gdash-0-unstable-2023-06-24.drv-0/source'
make: *** [Makefile:387: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gdash

---

Error logs: `aarch64-darwin`

gdash
<pre>      SDLOGLScreen::flip() in gdash-ogl.o
  "_glTexEnvi", referenced from:
      SDLOGLScreen::configure_size() in gdash-ogl.o
  "_glTexImage2D", referenced from:
      SDLOGLScreen::flip() in gdash-ogl.o
  "_glTexParameteri", referenced from:
      SDLOGLScreen::set_texture_bilinear(bool) in gdash-ogl.o
      SDLOGLScreen::start_element(_GMarkupParseContext*, char const*, char const**, char const**, void*, _GError**) in gdash-ogl.o
      SDLOGLScreen::configure_size() in gdash-ogl.o
  "_glVertex2f", referenced from:
      SDLOGLScreen::flip() in gdash-ogl.o
  "_glViewport", referenced from:
      SDLOGLScreen::configure_size() in gdash-ogl.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:1129: gdash] Error 1
make[2]: Leaving directory '/nix/build/nix-build-gdash-0-unstable-2023-06-24.drv-0/source/src'
make[1]: *** [Makefile:488: all-recursive] Error 1
make[1]: Leaving directory '/nix/build/nix-build-gdash-0-unstable-2023-06-24.drv-0/source'
make: *** [Makefile:387: all] Error 2</pre>
