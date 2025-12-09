From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 4.6.3 -> 4.6.4
Date: Tue, 09 Dec 2025 17:57:13 +0000
Message-ID: <469322.c3633537793@nixpkgs.nixlore.dev>
In-Reply-To: <469322@nixpkgs.nixlore.dev>
References: <469322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469322#issuecomment-3633537793
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469322`
Commit: `43ead8c0d0d78be0ff95d718ab5da0ba24063666`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- musescore

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- musescore

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- musescore

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- musescore

---

Error logs: `x86_64-darwin`

musescore
<pre>Updating &#x27;/nix/var/nix/builds/nix-61953-730031329/source/build/share/locale/instruments_ca@valencia.qm&#x27;...
    Generated 2010 translation(s) (2010 finished and 0 unfinished)
    Ignored 1053 untranslated source text(s)
[975/1121] Generating instruments_cs.qm
Updating &#x27;/nix/var/nix/builds/nix-61953-730031329/source/build/share/locale/instruments_cs.qm&#x27;...
    Generated 2884 translation(s) (2884 finished and 0 unfinished)
    Ignored 179 untranslated source text(s)
[976/1121] Generating instruments_cy.qm
FAILED: [code=139] share/locale/instruments_cy.qm /nix/var/nix/builds/nix-61953-730031329/source/build/share/locale/instruments_cy.qm
cd /nix/var/nix/builds/nix-61953-730031329/source/build/share/locale &amp;&amp; /nix/store/i7c7r2g0zycvi7wh3rnw1dx3aglbvw2d-cmake-4.1.2/bin/cmake -E make_directory /nix/var/nix/builds/nix-61953-730031329/source/build/share/locale &amp;&amp; /nix/store/0zlml0ay6crds9afm77nyvhqaiimib6w-qttools-6.10.1/bin/lrelease /nix/var/nix/builds/nix-61953-730031329/source/share/locale/instruments_cy.ts -qm /nix/var/nix/builds/nix-61953-730031329/source/build/share/locale/instruments_cy.qm
[977/1121] Building CXX object src/app/CMakeFiles/MuseScoreStudio.dir/internal/consoleapp.cpp.o
In file included from /nix/var/nix/builds/nix-61953-730031329/source/src/app/internal/consoleapp.cpp:23:
In file included from /nix/var/nix/builds/nix-61953-730031329/source/src/app/internal/consoleapp.h:44:
In file included from /nix/var/nix/builds/nix-61953-730031329/source/src/notation/inotationconfiguration.h:32:
In file included from /nix/var/nix/builds/nix-61953-730031329/source/src/notation/notationtypes.h:47:
/nix/var/nix/builds/nix-61953-730031329/source/src/engraving/dom/note.h:383:28: warning: virtual method &#x27;lastElementBeforeSegment&#x27; is inside a &#x27;final&#x27; class and can never be overridden [-Wunnecessary-virtual-specifier]
  383 |     virtual EngravingItem* lastElementBeforeSegment();
      |                            ^
1 warning generated.
ninja: build stopped: subcommand failed.</pre>
