From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: 1.2.70 -> 1.2.72
Date: Mon, 08 Dec 2025 09:44:57 +0000
Message-ID: <467531.c3625976487@nixpkgs.nixlore.dev>
In-Reply-To: <467531@nixpkgs.nixlore.dev>
References: <467531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467531#issuecomment-3625976487
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467531 --package SDL.tests --package SDL`
Commit: `e14841b8100af8364367673aa7e8d1c9e9397d03`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- SDL.tests.dosbox

  :white_check_mark: 8 packages built:

- SDL
- SDL.tests.SDL_image
- SDL.tests.SDL_image.dev (SDL.tests.SDL_image.dev.dev)
- SDL.tests.SDL_mixer
- SDL.tests.SDL_mixer.dev (SDL.tests.SDL_mixer.dev.dev)
- SDL.tests.SDL_sound
- SDL.tests.SDL_ttf
- SDL.tests.pkg-config

---

Error logs: `aarch64-darwin`

SDL.tests.dosbox
<pre>      DOSBOX_Init() in dosbox.o
  &quot;Property::Set_values(char const* const*)&quot;, referenced from:
      DOSBOX_Init() in dosbox.o
  &quot;Property::Set_help(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;)&quot;, referenced from:
      DOSBOX_Init() in dosbox.o
  &quot;Section_prop::Get_string(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) const&quot;, referenced from:
      DOSBOX_RealInit(Section*) in dosbox.o
  &quot;_cpudecoder&quot;, referenced from:
      Normal_Loop() in dosbox.o
  &quot;_int10&quot;, referenced from:
      DOSBOX_RealInit(Section*) in dosbox.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:411: dosbox] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-13610-163357033/dosbox-0.74-3/src&#x27;
make[2]: *** [Makefile:448: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-13610-163357033/dosbox-0.74-3/src&#x27;
make[1]: *** [Makefile:383: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-13610-163357033/dosbox-0.74-3&#x27;
make: *** [Makefile:324: all] Error 2</pre>
