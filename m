From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: pin `python3Packages.curl-cffi` at v0.14.0
Date: Fri, 05 Jun 2026 21:46:22 +0000
Message-ID: <528578.c4635781632@nixpkgs.nixlore.dev>
In-Reply-To: <528578@nixpkgs.nixlore.dev>
References: <528578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528578#issuecomment-4635781632
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528578`
Commit: `751cbfa46b50fb197b27c9498d4aab6d5f2c0381`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- mealie
- minitube
- scdl
- spotdl

  :white_check_mark: 105 packages built:

- adl
- ani-cli
- auto-editor
- bilibili-tui
- bluebubbles
- botamusique
- castero
- catt
- celluloid
- cine
- clapper
- clapper-enhancers
- cliamp
- cplay-ng
- curseradio
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- hydrus
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- linux-wallpaperengine
- liquidsoap
- lollypop
- memento
- mkchromecast
- monophony
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.mpv
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.mpv
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- sharedown
- shira
- simple-live-app
- somafm-cli
- stremio-linux-shell
- subtitleedit
- svp
- switchfin
- szurubooru.server
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- video-downloader
- vrcvideocacher
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

Error logs: `x86_64-linux`

mealie
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Found duplicated packages in closure for dependency &#x27;curl_cffi&#x27;:
  curl_cffi 0.14.0 (/nix/store/n11fj95456q1pazslr0d3gqxaq0w6dn7-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/jqxrpmzh936h254qypbw82vlq96ccl1a-mealie-3.16.0
      ...depending on: /nix/store/9rnnkm1xvdhzp6x14qmrpkl1as6106q2-python3.13-httpx-curl-cffi-0.1.5
      ...depending on: /nix/store/n11fj95456q1pazslr0d3gqxaq0w6dn7-python3.13-curl-cffi-0.14.0
  curl_cffi 0.14.0 (/nix/store/y0cqhjdmwhm0zpvwd60vaarwk90mbh7c-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/jqxrpmzh936h254qypbw82vlq96ccl1a-mealie-3.16.0
      ...depending on: /nix/store/pjmqsgc1nil0hyql4p252jb3yvbnhhwf-yt-dlp-2026.03.17
      ...depending on: /nix/store/y0cqhjdmwhm0zpvwd60vaarwk90mbh7c-python3.13-curl-cffi-0.14.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

minitube
<pre>                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/QtGui:6,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgets:3,
                 from src/subscriptionimportview.h:4,
                 from src/subscriptionimportview.cpp:1:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
src/subscriptionimportview.cpp: In member function &#x27;virtual void SubscriptionImportView::showEvent(QShowEvent*)&#x27;:
src/subscriptionimportview.cpp:100:52: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  100 | void SubscriptionImportView::showEvent(QShowEvent *event) {}
      |                                        ~~~~~~~~~~~~^~~~~</pre>

scdl
<pre>patching script interpreter paths in /nix/store/dczx0dhc2brv5bwfi0z7zjjriakzplkb-scdl-3.0.5-dist
Rewriting #!/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13 to #!/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13
wrapping `/nix/store/qdxbdvzjrhknhqipxrp9m77plwpp4rb1-scdl-3.0.5/bin/scdl&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Found duplicated packages in closure for dependency &#x27;curl_cffi&#x27;:
  curl_cffi 0.14.0 (/nix/store/n11fj95456q1pazslr0d3gqxaq0w6dn7-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/qdxbdvzjrhknhqipxrp9m77plwpp4rb1-scdl-3.0.5
      ...depending on: /nix/store/svry5jkqxn0g7678x5jjykinfyb4nmsa-python3.13-soundcloud-v2-1.7.0
      ...depending on: /nix/store/n11fj95456q1pazslr0d3gqxaq0w6dn7-python3.13-curl-cffi-0.14.0
  curl_cffi 0.14.0 (/nix/store/y0cqhjdmwhm0zpvwd60vaarwk90mbh7c-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/qdxbdvzjrhknhqipxrp9m77plwpp4rb1-scdl-3.0.5
      ...depending on: /nix/store/pjmqsgc1nil0hyql4p252jb3yvbnhhwf-yt-dlp-2026.03.17
      ...depending on: /nix/store/y0cqhjdmwhm0zpvwd60vaarwk90mbh7c-python3.13-curl-cffi-0.14.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

spotdl
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Found duplicated packages in closure for dependency &#x27;curl_cffi&#x27;:
  curl_cffi 0.14.0 (/nix/store/n11fj95456q1pazslr0d3gqxaq0w6dn7-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/y90989y9zgrvjz47b568qjbs6l5mbfb7-spotdl-4.5.0
      ...depending on: /nix/store/svry5jkqxn0g7678x5jjykinfyb4nmsa-python3.13-soundcloud-v2-1.7.0
      ...depending on: /nix/store/n11fj95456q1pazslr0d3gqxaq0w6dn7-python3.13-curl-cffi-0.14.0
  curl_cffi 0.14.0 (/nix/store/y0cqhjdmwhm0zpvwd60vaarwk90mbh7c-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/y90989y9zgrvjz47b568qjbs6l5mbfb7-spotdl-4.5.0
      ...depending on: /nix/store/pjmqsgc1nil0hyql4p252jb3yvbnhhwf-yt-dlp-2026.03.17
      ...depending on: /nix/store/y0cqhjdmwhm0zpvwd60vaarwk90mbh7c-python3.13-curl-cffi-0.14.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>
