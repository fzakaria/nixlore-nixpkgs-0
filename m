From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: 2.36.0 -> 2.36.1
Date: Thu, 17 Sep 2026 02:08:07 +0000
Message-ID: <564057.c5707355073@nixpkgs.nixlore.dev>
In-Reply-To: <564057@nixpkgs.nixlore.dev>
References: <564057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564057#issuecomment-5707355073
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564057 --additional-package audiobookshelf.passthru.tests`
Commit: `ffa14f3feb9623fe5699a2cfd7a9ab8b7439d7dd`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- audiobookshelf
- audiobookshelf.passthru.tests.basic

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- auto-editor
- jellyfin
- manim-slides
- python313Packages.manim
- stremio-service
- tone

  :white_check_mark: 42 packages built:

- audiobookshelf
- audiobookshelf.passthru.tests.basic
- displaycal
- escrotum
- ffcast
- ffmpeg-full (ffmpeg_9-full)
- ffmpeg_7-full
- ffmpeg_8-full
- giph
- git-sim
- handbrake
- imagination
- immich
- jellyfin-ffmpeg
- kdePackages.kdenlive
- liquidsoap
- manim
- midivisualizer
- peek
- printrun
- python313Packages.gdsfactory
- python313Packages.manimgl
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pyrender
- python313Packages.pytmx
- python313Packages.vmas
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pyrender
- python314Packages.pytmx
- restream
- rofi-screenshot
- szurubooru.server
- tdarr
- tdarr-node
- tdarr-server
- wlr-layout-ui
- xevd
- xeve

---

Error logs: `aarch64-linux`

auto-editor
<pre>CC: std/private/decode_helpers.nim
CC: parsejson.nim
CC: json.nim
CC: util/lang.nim
CC: av.nim
/build/nimcache/@mav.nim.c: In function &#x27;initEnCtx__ni_u65&#x27;:
/build/nimcache/@mav.nim.c:1519:36: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1519 |                 if (!!(((*codec_p0).sample_fmts == ((enum AVSampleFormat*) NIM_NIL)))) goto LA7_;
      |                                    ^
/build/nimcache/@mav.nim.c:1520:57: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1520 |                 (*encoderCtx_1).sample_fmt = (*codec_p0).sample_fmts[((NI)0)];
      |                                                         ^
/build/nimcache/@mav.nim.c: In function &#x27;addStream__ni_u3080&#x27;:
/build/nimcache/@mav.nim.c:1931:49: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1931 |                 (*ctx_1).sample_fmt = (*codec_1).sample_fmts[((NI)0)];
      |                                                 ^
Error: execution of an external compiler program &#x27;gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/0zbyxm5lmcv16bg2675nx21fzp7rcin4-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@mav.nim.c.o /build/nimcache/@mav.nim.c&#x27; failed with exit code: 1

build phase failed</pre>

manim-slides
<pre>copying path &#x27;/nix/store/gznica5k1ac5ssi308hj2vd8hp4yh9dv-qtpositioning-6.11.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/sdzwv90nrinls6iqrmxpcdv7cjrbgpw2-qtspeech-6.11.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9q066j1wv35y12kff07rib8isdd3w2vh-python3.14-python-pptx-1.0.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/h0vc5zpdq8g4jlf14p5yzhq23nnbh34g-qtwebengine-6.11.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/wdx6bij0zqwaz2jgddl7vci1xl5f91av-python3.14-pyqt6-6.11.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/z91zzvj61k6dqki0wgk9dyrjg5kb37av-python3.14-pyqt6-6.11.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Using checkPhaseThreadLimitHook</pre>

python313Packages.manim
<pre>
    @classmethod
    def from_call(
        cls,
        func: Callable[[], TResult],
        when: Literal[&quot;collect&quot;, &quot;setup&quot;, &quot;call&quot;, &quot;teardown&quot;],
        reraise: type[BaseException] | tuple[type[BaseException], ...] | None = None,
    ) -&gt; CallInfo[TResult]:
        &quot;&quot;&quot;Call func, wrapping the result in a CallInfo.

        :param func:
            The function to call. Called without arguments.
        :type func: Callable[[], _pytest.runner.TResult]
        :param when:
            The phase in which the function is called.
        :param reraise:
            Exception or exceptions that shall propagate if raised by the
            function, instead of being wrapped in the CallInfo.
        &quot;&quot;&quot;
        excinfo = None</pre>
