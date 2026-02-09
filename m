From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.6.6 -> 2.6.8
Date: Mon, 09 Feb 2026 11:05:49 +0000
Message-ID: <488632.c3871061168@nixpkgs.nixlore.dev>
In-Reply-To: <488632@nixpkgs.nixlore.dev>
References: <488632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488632#issuecomment-3871061168
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488632`
Commit: `b41ec766ccad4f6f61e07ee3b472e062a8688c2a`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- mov-cli
- mov-cli.dist
- previewqt
- spotdl
- spotdl.dist
- switchfin

  :white_check_mark: 89 packages built:

- ani-cli
- auto-editor
- botamusique
- catt
- catt.dist
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- deno
- dmlive
- dra-cla
- era
- feishin
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gleam
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- jellyfin-tui
- jellytui
- kodiPackages.sendtokodi
- mkchromecast
- mkchromecast.dist
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pinchflat
- pipe-viewer
- pipe-viewer.devdoc
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp.dist
- quarto
- quartoMinimal
- radio-cli
- rstudio
- rstudioWrapper
- shira
- shira.dist
- somafm-cli
- subtitleedit
- szurubooru.server
- szurubooru.server.dist
- tomato-c
- video-downloader
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---

Error logs: `aarch64-darwin`

previewqt
<pre>-- Installing: /nix/store/gkrmb49c62f3fxzhkiy3qp6d6f5c7kr1-previewqt-5.0/share/icons/hicolor/128x128/apps/org.previewqt.PreviewQt.png
-- Installing: /nix/store/gkrmb49c62f3fxzhkiy3qp6d6f5c7kr1-previewqt-5.0/share/icons/hicolor/256x256/apps/org.previewqt.PreviewQt.png
-- Installing: /nix/store/gkrmb49c62f3fxzhkiy3qp6d6f5c7kr1-previewqt-5.0/share/icons/hicolor/512x512/apps/org.previewqt.PreviewQt.png
-- Installing: /nix/store/gkrmb49c62f3fxzhkiy3qp6d6f5c7kr1-previewqt-5.0/share/icons/hicolor/1024x1024/apps/org.previewqt.PreviewQt.png
-- Installing: /nix/store/gkrmb49c62f3fxzhkiy3qp6d6f5c7kr1-previewqt-5.0/share/metainfo/org.previewqt.PreviewQt.metainfo.xml
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/gkrmb49c62f3fxzhkiy3qp6d6f5c7kr1-previewqt-5.0/bin /nix/store/gkrmb49c62f3fxzhkiy3qp6d6f5c7kr1-previewqt-5.0/sbin /nix/store/gkrmb49c62f3fxzhkiy3qp6d6f5c7kr1-previewqt-5.0/libexec /nix/store/gkrmb49c62f3fxzhkiy3qp6d6f5c7kr1-previewqt-5.0/Applications
/nix/store/s7zi6qvjp6jh2j0k54b6v4q2rgszy6w6-wrap-qt6-apps-hook/nix-support/setup-hook: line 80:  2593 Done                       find &quot;$targetDir&quot; ! -type d -executable -print0
      2594 Segmentation fault: 11     | while IFS= read -r -d &#x27;&#x27; file; do
    isELF &quot;$file&quot; || isMachO &quot;$file&quot; || continue; if [ -h &quot;$file&quot; ]; then
        target=&quot;$(readlink -e &quot;$file&quot;)&quot;; echo &quot;wrapping $file -&gt; $target&quot;; rm &quot;$file&quot;; makeQtWrapper &quot;$target&quot; &quot;$file&quot;;
    else
        if [ -f &quot;$file&quot; ]; then
            echo &quot;wrapping $file&quot;; wrapQtApp &quot;$file&quot;;
        fi;
    fi;
done</pre>

switchfin
<pre>[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/presenter.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recycling_grid.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recyling_video.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/search_list.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
1 warning generated.
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1187: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
