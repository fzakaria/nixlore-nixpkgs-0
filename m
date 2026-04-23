From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal_1_20: init at 1.20.3
Date: Thu, 23 Apr 2026 19:56:30 +0000
Message-ID: <512881.c4307488691@nixpkgs.nixlore.dev>
In-Reply-To: <512881@nixpkgs.nixlore.dev>
References: <512881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512881#issuecomment-4307488691
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512881`
Commit: `8f72485a3e9e1d8d60fa8d91c407e230686d37f3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ahk_x11
- crystalline

  :white_check_mark: 21 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal (crystal_1_20)
- crystal.bin (crystal_1_20.bin)
- crystal.lib (crystal_1_20.lib)
- crystal2nix
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-linux`

ahk_x11
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}
install -D -m 0755 -t /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7/bin/ bin/ahk_x11
install -D -m 0644 assets/ahk_x11.png /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7/share/icons/hicolor/48x48/mimetypes/application-x-ahk_x11.png
install -D -m 0644 -t /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7/share/mime/packages/ assets/ahk_x11-mime.xml
install -D -m 0644 -t /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7/share/applications/ assets/ahk_x11.desktop
install -D -m 0644 -t /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7/share/applications/ assets/ahk_x11-compiler.desktop
install -D -m 0644 -t /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7/share/applications/ assets/ahk_x11-windowspy.desktop
Running phase: dropIconThemeCache
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;dropIconThemeCache&quot;}
Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
shrinking RPATHs of ELF executables and libraries in /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7
shrinking /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7/bin/ahk_x11
checking for references to /build/ in /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7...
patching script interpreter paths in /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7
stripping (with command strip and flags -S -p) in  /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7/bin
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
/nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux/setup: line 1766: [: /nix/store/b22rnk5fdxkj3a1kgzs705lg884w1d2s-ahk_x11-1.0.7/bin/ahk_x11: unary operator expected
/nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux/setup: line 1765:  1059 Segmentation fault         (core dumped) $f --help &gt; /dev/null</pre>

crystalline
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/498ggvxcac06kn6pr2h8smk98xyrnzyl-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Showing last frame. Use --error-trace for full trace.

In /nix/store/ymnfx29jq92yvbga4p8pzx33aq3v2wdw-crystal-1.20.0-lib/crystal/log/dispatch.cr:90:26

 90 | @mutex.synchronize do
                         ^
Error: type must be Nil, not (IO | Nil)
[9/14] Semantic (main)                   </pre>
