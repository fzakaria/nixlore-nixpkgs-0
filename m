From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] ffmpeg_4: 4.4.6 -> 4.4.8
Date: Fri, 26 Jun 2026 09:51:53 +0000
Message-ID: <534397.c4808439127@nixpkgs.nixlore.dev>
In-Reply-To: <534397@nixpkgs.nixlore.dev>
References: <534397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534397#issuecomment-4808439127
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534397`
Commit: `51af8b6b00ec6e875f208baf54324b95b8dda453`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- karlyriceditor

  :white_check_mark: 12 packages built:

- ffmpeg_4
- ffmpeg_4-full
- ffmpeg_4-headless
- linphonePackages.liblinphone
- linphonePackages.linphone-desktop
- linphonePackages.mediastreamer2
- linphonePackages.msopenh264
- msilbc
- reaper
- spotify
- spotifywm
- sview

---

karlyriceditor
<pre>      |
        ^
In file included from mainwindow.cpp:45:
videogenerator.h:62:9: error: &#x27;QElapsedTimer&#x27; does not name a type; did yo
u mean &#x27;QBasicTimer&#x27;?
   62 |         QElapsedTimer   m_totalRenderTime;
      |         ^~~~~~~~~~~~~
      |         QBasicTimer
videogenerator.h:63:9: error: &#x27;QElapsedTimer&#x27; does not name a type; did yo
u mean &#x27;QBasicTimer&#x27;?
   63 |         QElapsedTimer   m_lastImageUpdate;
      |         ^~~~~~~~~~~~~
      |         QBasicTimer
mainwindow.cpp: In member function &#x27;virtual void MainWindow::closeEvent(QCloseE
vent*)&#x27;:
mainwindow.cpp:139:5: warning: this &#x27;if&#x27; clause does not guard... [8;;http
s://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmisleading-ind
entation^G-Wmisleading-indentation8;;^G]
  139 |     if ( m_mediaPlayer )
      |     ^~
mainwindow.cpp:142:9: note: ...this statement, but the latter is misleadingly indent
ed as if it were guarded by the &#x27;if&#x27;
  142 |         if ( m_project &amp;&amp; !tryCloseCurrentProject() )
      |         ^~
make[1]: *** [Makefile:1236: mainwindow.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:47: sub-src-make_first] Error 2</pre>
