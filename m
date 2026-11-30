From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {mpv-unwrapped,macism}: ensure the builds respect deployment target
Date: Mon, 30 Nov 2026 12:51:24 +0000
Message-ID: <595455.c7279017213@nixpkgs.nixlore.dev>
In-Reply-To: <595455@nixpkgs.nixlore.dev>
References: <595455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595455#issuecomment-7279017213
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit: `277da3d83333d01008f6838f34e6ba5db0c8d358`

---
### `aarch64-darwin` (macOS 15.8.3 host)

  ❌ 5 packages failed to build:

- flet-client-flutter
- hydrus
- python313Packages.mpv
- python314Packages.mpv
- switchfin

  ✅ 37 packages built:

- ani-cli
- anilibria-winmaclinux
- anki
- bilibili-tui
- cplay-ng
- curseradio
- dmlive
- feishin
- ff2mpv
- ff2mpv-go
- gonic
- gophertube
- gtk-pipe-viewer
- invidtui
- jellyfin-desktop
- jellyfin-tui
- jellytui
- jftui
- ki-ng
- macism
- mnemosyne
- mov-cli
- mpv
- mpv-unwrapped
- ostui
- pipe-viewer
- python313Packages.anki-audio
- python314Packages.anki-audio
- radio-cli
- radioboat
- somafm-cli
- supersonic
- termusic
- wtwitch
- youtube-tui
- ytfzf
- ytui-music

---
### `aarch64-darwin` (macOS 26.2 builder, `--store ssh-ng://…`)

  ❌ 5 packages failed to build:

- flet-client-flutter
- hydrus
- python313Packages.mpv
- python314Packages.mpv
- switchfin

  ✅ 37 packages built:

- ani-cli
- anilibria-winmaclinux
- anki
- bilibili-tui
- cplay-ng
- curseradio
- dmlive
- feishin
- ff2mpv
- ff2mpv-go
- gonic
- gophertube
- gtk-pipe-viewer
- invidtui
- jellyfin-desktop
- jellyfin-tui
- jellytui
- jftui
- ki-ng
- macism
- mnemosyne
- mov-cli
- mpv
- mpv-unwrapped
- ostui
- pipe-viewer
- python313Packages.anki-audio
- python314Packages.anki-audio
- radio-cli
- radioboat
- somafm-cli
- supersonic
- termusic
- wtwitch
- youtube-tui
- ytfzf
- ytui-music

---
### `aarch64-darwin`: failures also present on the base (`d9479961b0aad699cf4ab2f6b5b4d8751dabeaea`), built on macOS 26.2

  ❌ 5 packages failed to build:
<dl>
    <dd>flet-client-flutter
<pre>[   +3 ms] Skipping generating generated_plugin_registrant.h because it is
up-to-date.
[   +1 ms] Skipping generating generated_plugin_registrant.cc because it is up-to-date.
[   +1 ms] Skipping generating generated_plugins.cmake because it is up-to-date.
[  +10 ms] Skipping generating GeneratedPluginRegistrant.swift because it is up-to-date.
[  +71 ms] &quot;flutter linux&quot; took 1,476ms.
[  +13 ms] executing: sw_vers -productName

[  +10 ms] Oops; flutter has exited unexpectedly: &quot;ProcessException: Failed to find &quot;sw_vers&quot; in the search
path.</pre></dd>
    <dd>hydrus
<pre>Depends on python314Packages.mpv, which fails to build below.</pre></dd>
    <dd>python313Packages.mpv
<pre>Same failure as python314Packages.mpv.</pre></dd>
    <dd>python314Packages.mpv
<pre>Binary file &quot;/usr/lib/system/libsystem_c.dylib&quot;, at abort+0x7c
[0x192862850]
Binary file &quot;/usr/lib/libc++abi.dylib&quot;, at _ZN10__cxxabiv130__aligned_malloc_with_fallbackEm+0x0 [0x192911858]
Binary file &quot;/usr/lib/libc++abi.dylib&quot;, at _ZL29demangling_unexpected_handlerv+0x0 [0x1929004d4]
Binary file &quot;/usr/lib/libobjc.A.dylib&quot;, at _ZL15_objc_terminatev+0x9c [0x19252c414]
Binary file &quot;/usr/lib/libc++abi.dylib&quot;, at _ZSt11__terminatePFvvE+0x10 [0x192910c2c]
Binary file &quot;/usr/lib/libc++abi.dylib&quot;, at __cxa_get_exception_ptr+0x0 [0x192914394]
Binary file &quot;/usr/lib/libc++abi.dylib&quot;, at _ZN10__cxxabiv1L12failed_throwEPNS_15__cxa_exceptionE+0x0 [0x19291433c]
Binary file &quot;/usr/lib/libobjc.A.dylib&quot;, at objc_exception_throw+0x1c0 [0x192522580]
Binary file &quot;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&quot;, at -[__NSPlaceholderDictionary
initWithObjects:forKeys:count:]+0x2fc [0x192b74478]
Binary file &quot;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&quot;, at +[NSDictionary
dictionaryWithObjects:forKeys:count:]+0x34 [0x192b15360]
Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at
__NSCoreUIImageRepGetSystemAppearanceRenderer_block_invoke+0x6c [0x196dfc738]
Binary file &quot;/usr/lib/system/libdispatch.dylib&quot;, at _dispatch_client_callout+0x10 [0x1927baad4]
Binary file &quot;/usr/lib/system/libdispatch.dylib&quot;, at _dispatch_once_callout+0x20 [0x1927a3a60]
Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSCoreUIImageRep initWithCocoaName:]+0x240
[0x197bc5d70]
Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSCoreUIImageRep imageRepWithCocoaName:]+0x20
[0x197bc5d98]
Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSImage _coreUIImageNamed:]+0x50 [0x1975a89fc]
Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSImage _systemImageNamed:]+0xd4 [0x1975a8f94]
Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSImage imageNamed:]+0x19c [0x1975a8c0c]
Binary file &quot;/nix/store/kclhlqjvara2kfgv15x4gdfmvfplj14i-mpv-0.42.0/lib/libmpv.2.dylib&quot;, at $s5swift8TouchBarCyAcA6AppHubCcfc+0x4e4
[0x109af39d8]
Binary file &quot;/nix/store/kclhlqjvara2kfgv15x4gdfmvfplj14i-mpv-0.42.0/lib/libmpv.2.dylib&quot;, at $s5swift8TouchBarCyAcA6AppHubCcfC+0x24
[0x109af34e8]</pre></dd>
    <dd>switchfin
<pre>In file included from
/nix/var/nix/builds/nix-89581-3474040757/source/library/borealis/library/lib/extern/yoga/yoga/Utils.h:10:
In file included from /nix/var/nix/builds/nix-89581-3474040757/source/library/borealis/library/lib/extern/yoga/yoga/YGNode.h:10:
In file included from /nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/cstdint:146:
In file included from /nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/__config:15:
/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/__configuration/availability.h:204:4: error: &quot;The
selected platform is no longer supported by libc++.&quot; [-Werror,-W#warnings]
204 | #  warning &quot;The selected platform is no longer supported by libc++.&quot;</pre></dd>
  </dl>

---
### `aarch64-darwin`: built on macOS 26.2, launched on macOS 15.8.3

Base (`d9479961b0aad699cf4ab2f6b5b4d8751dabeaea`):

  ❌ 2 packages failed to launch:
<dl>
    <dd>macism
<pre>$ open -W -n
/nix/store/5w1grvszpyw5jqi859n09lyi9kax7ahn-macism-3.0.10/Applications/TemporaryWindow.app
open: /nix/store/5w1grvszpyw5jqi859n09lyi9kax7ahn-macism-3.0.10/Applications/TemporaryWindow.app: The file “TemporaryWindow” couldn’t be
opened. (NSCocoaErrorDomain 256)</pre></dd>
    <dd>mpv-unwrapped
<pre>$
/nix/store/i07qlqnl93cm1x5wjry5301pysi49zmb-mpv-0.42.0/Applications/mpv.app/Contents/MacOS/mpv --no-config --length=2 av://lavfi:testsrc
Segmentation fault: 11

Crash report, crashed thread (com.apple.main-thread):
EXC_BAD_ACCESS (SIGSEGV) KERN_INVALID_ADDRESS at 0x0000000000000000
0  ???   0x0
1  mpv   EventHelper.subscribe(_:event:)
2  mpv   MenuBar.init(_:)
3  mpv   MenuBar.__allocating_init(_:)
4  mpv   partial apply for closure #1 in AppHub.initMpv(_:)
5  mpv   partial apply for thunk for @callee_guaranteed () -&gt; ()</pre></dd>
  </dl>

PR (`277da3d83333d01008f6838f34e6ba5db0c8d358`):

  ✅ 2 packages launched:

- macism
- mpv-unwrapped

---
### `x86_64-linux`

  ✅ 1 package passed:

- nixosTests.mpv
