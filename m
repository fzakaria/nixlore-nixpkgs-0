From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: remove vestigial bs2bSupport flag
Date: Fri, 17 Jul 2026 04:20:57 +0000
Message-ID: <542391.c4998943079@nixpkgs.nixlore.dev>
In-Reply-To: <542391@nixpkgs.nixlore.dev>
References: <542391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542391#issuecomment-4998943079
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542391`
Commit: `4f210bb6a9aa637d7c4282057353a24b8bd14f3b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- minitube

  :white_check_mark: 91 packages built:

- adl
- ani-cli
- anilibria-winmaclinux
- anki
- bilibili-tui
- bluebubbles
- castero
- celluloid
- cine
- cplay-ng
- curseradio
- delfin
- dmlive
- dra-cla
- feishin
- ff2mpv
- ff2mpv-go
- finamp
- fladder
- flet-client-flutter
- gonic
- gophertube
- gtk-pipe-viewer
- harmonoid
- haruna
- hydrus
- hypnotix
- interstellar
- invidtui
- jellyfin-desktop
- jellyfin-mpv-shim
- jellyfin-tui
- jellyflix
- jellytui
- jftui
- kazumi
- kdePackages.kalarm
- kdePackages.mpvqt
- kdePackages.plasmatube
- kdePackages.wallpaper-engine-plugin
- ki
- kikoplay
- klipperscreen
- linux-wallpaperengine
- losange
- mangayomi
- memento
- mnemosyne
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpv-unwrapped
- mpvScripts.inhibit-gnome
- mpvScripts.mpris
- mpvpaper
- musicpod
- oneanime
- ostui
- photoqt
- piliplus
- pipe-viewer
- plex-mpv-shim
- plezy
- previewqt
- python313Packages.mpv
- python314Packages.mpv
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- rssguard
- simple-live-app
- somafm-cli
- spotube
- stremio-linux-shell
- subtitleedit
- supersonic
- supersonic-wayland
- svp
- switchfin
- termusic
- tomato-c
- tsukimi
- vidcutter
- wiliwili
- wtwitch
- youtube-tui
- ytfzf
- ytui-music

---

minitube
<pre>src/downloadview.cpp:68:42: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
   68 | void DownloadView::showEvent(QShowEvent *event) {
      |                              ~~~~~~~~~~~~^~~~~
src/downloadlistview.cpp:78:27: warning: &#x27;int QMouseEvent::y() const&#x27; is deprecated: Use position() [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   78 |     const int y = event-&gt;y() - itemRect.y() - buttonRect.y();
      |                   ~~~~~~~~^~
/nix/store/bmxdr74jgv4z0bkkzjhkbmdpy9y3yvvw-qtbase-6.11.1/include/QtGui/qevent.h:229:16: note: declared here
  229 |     inline int y() const { return qRound(position().y()); }
      |                ^
src/downloadview.cpp: In member function &#x27;virtual void DownloadView::hideEvent(QHideEvent*)&#x27;:
src/downloadview.cpp:75:42: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
   75 | void DownloadView::hideEvent(QHideEvent *event) {
      |                              ~~~~~~~~~~~~^~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/bmxdr74jgv4z0bkkzjhkbmdpy9y3yvvw-qtbase-6.11.1/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~</pre>
