From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electron: allow use of suid sandbox
Date: Sun, 11 Oct 2026 14:39:00 +0000
Message-ID: <560945.c6110148627@nixpkgs.nixlore.dev>
In-Reply-To: <560945@nixpkgs.nixlore.dev>
References: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945#issuecomment-6110148627
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560945`
Commit: `c6fc0113cd603a3640ca07068170e0fac45c23d1`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- inav-configurator

  ❌ 6 packages failed to build:

- ddm
- mullvad-vpn
- silverfort-client
- teams-for-linux
- rstudio
- rstudioWrapper

  ✅ 150 packages built:

- appium-inspector
- actual-client
- blockbench
- breaktimer
- affine-bin
- affine
- ariang-native
- camunda-modeler
- antimatter-dimensions
- bitwarden-directory-connector
- aonsoku
- awakened-poe-trade
- deezer-desktop
- bitwarden-desktop
- caprine
- antares
- cheating-daddy
- electron (electron_43)
- bilibili
- deltachat-desktop
- bruno
- drawio
- drawio-headless
- breitbandmessung
- expresslrs-configurator
- electron_42
- electron_44
- figma-linux
- fastmail-desktop
- fcast-receiver
- ente-desktop
- bitfocus-companion
- flaci
- folia-major
- dopamine
- folo
- gitify
- gomuks-desktop
- equibop
- google-chat-linux
- chatd
- element-desktop
- github-desktop
- headlamp
- headset
- goofcord
- feishin
- gridtracker2
- filen-desktop
- freetube
- gdlauncher-carbon
- goose-desktop
- iptvnator
- kando
- knockoutcitylauncher
- kopia-ui
- kuro
- legcord
- httptoolkit
- lx-music-desktop
- electron-fiddle
- losslesscut
- mattermost-desktop
- morgen
- mqtt-explorer
- ivpn-ui
- netron
- nix-tour
- musicfree-desktop
- obsidian
- marktext
- openfortivpn-webview
- isabelle
- isabelle-components.isabelle-linter
- penpot-desktop
- picgo
- pocket-casts
- pandoc-drawio-filter
- pritunl-client
- mailspring
- protonmail-desktop
- pear-desktop
- pvzge
- notion-electron
- graphest
- raindrop
- proton-pass
- revolt-desktop
- opencode-desktop
- python314Packages.mkdocs-drawio-exporter
- rocketchat-desktop
- ride
- session-desktop
- r2modman
- shiru
- shogihome
- sieve-editor-gui
- podman-desktop
- signal-desktop
- slacky
- siyuan
- sparkle
- splayer-next
- standardnotes
- stoat-desktop
- repath-studio
- super-productivity
- stretchly
- sylk
- anytype
- terra-station
- tetrio-desktop
- thorium-reader
- frama-c-gui
- sharedown
- twinejs
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- vesktop
- trilium-desktop
- threema-desktop
- tlaps
- t3code
- webcord
- webcord-vencord
- webeep-sync
- webtorrent_desktop
- waypaper-engine
- vikunja-desktop
- wire-desktop
- yandex-music
- ytdownloader
- ytmdesktop
- z-library-desktop
- whatsapp-electron
- zepp-simulator
- zennotes-desktop
- zulip
- voicevox
- vrcx
- winboat
- python313Packages.mkdocs-drawio-exporter
- slimevr
- heroic-unwrapped
- heroic
- bs-manager
- itch

---

Error logs: `x86_64-linux`

mullvad-vpn
<pre>   Start at  11:48:51
   Duration  771ms (transform 2.10s, setup 0ms, import 3.47s, tests 361ms, environment 2ms)

Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Copying &#x27;/nix/store/plz8wrcb6bzivgph0pn9ijipbdgwgy3a-mullvad-vpn.desktop/share/applications/mullvad-vpn.desktop&#x27; into &#x27;/nix/store/yn7cb1c5jc2xwgyc2qmnjsssy22cbgdj-mullvad-vpn-2026.5/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/yn7cb1c5jc2xwgyc2qmnjsssy22cbgdj-mullvad-vpn-2026.5
checking for references to /build/ in /nix/store/yn7cb1c5jc2xwgyc2qmnjsssy22cbgdj-mullvad-vpn-2026.5...
patching script interpreter paths in /nix/store/yn7cb1c5jc2xwgyc2qmnjsssy22cbgdj-mullvad-vpn-2026.5
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2026.5 in the output of the command /nix/store/yn7cb1c5jc2xwgyc2qmnjsssy22cbgdj-mullvad-vpn-2026.5/bin/mullvad-vpn --version
[1341:1011/114852.782487:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
Did not find version 2026.5 in the output of the command /nix/store/yn7cb1c5jc2xwgyc2qmnjsssy22cbgdj-mullvad-vpn-2026.5/bin/mullvad-vpn --help
[1350:1011/114853.065727:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.</pre>

teams-for-linux
<pre>✅ Release info ready for Linux publishing
   Release Name: 2.23.0
   Release Date: 2026-09-26
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
~/source/build/icons ~/source
~/source
Copying &#x27;/nix/store/n3cayjcp9jg1v03ljsmnr13bq5imr2qp-teams-for-linux.desktop/share/applications/teams-for-linux.desktop&#x27; into &#x27;/nix/store/a3pd5sr6wicb1p22lw7iip9wg6cnx3ls-teams-for-linux-2.23.0/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/a3pd5sr6wicb1p22lw7iip9wg6cnx3ls-teams-for-linux-2.23.0
checking for references to /build/ in /nix/store/a3pd5sr6wicb1p22lw7iip9wg6cnx3ls-teams-for-linux-2.23.0...
patching script interpreter paths in /nix/store/a3pd5sr6wicb1p22lw7iip9wg6cnx3ls-teams-for-linux-2.23.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.23.0 in the output of the command /nix/store/a3pd5sr6wicb1p22lw7iip9wg6cnx3ls-teams-for-linux-2.23.0/bin/teams-for-linux --version
[1085:1011/121753.007560:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
Did not find version 2.23.0 in the output of the command /nix/store/a3pd5sr6wicb1p22lw7iip9wg6cnx3ls-teams-for-linux-2.23.0/bin/teams-for-linux --help
[1094:1011/121753.172774:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.</pre>

rstudio
<pre>In file included from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/string:58,
                 from /build/source/src/cpp/session/modules/chat/ChatSlots.hpp:19,
                 from /build/source/src/cpp/session/modules/chat/ChatSlotsTests.cpp:16:
In member function &#x27;std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::size_type std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::size() const [with _CharT = char; _Traits = std::char_traits&lt;char&gt;; _Alloc = std::allocator&lt;char&gt;]&#x27;,
    inlined from &#x27;bool std::operator==(const __cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;&amp;, const _CharT*) [with _CharT = char; _Traits = char_traits&lt;char&gt;; _Alloc = allocator&lt;char&gt;]&#x27; at /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/basic_string.h:4120:24,
    inlined from &#x27;testing::AssertionResult testing::internal::CmpHelperEQ(const char*, const char*, const T1&amp;, const T2&amp;) [with T1 = std::__cxx11::basic_string&lt;char&gt;; T2 = char [6]]&#x27; at /build/source/build/_deps/gtest-src/googletest/include/gtest/gtest.h:1394:11,
    inlined from &#x27;static testing::AssertionResult testing::internal::EqHelper::Compare(const char*, const char*, const T1&amp;, const T2&amp;) [with T1 = std::__cxx11::basic_string&lt;char&gt;; T2 = char [6]; typename std::enable_if&lt;((! std::is_integral&lt;_Tp&gt;::value) || (! std::is_pointer&lt;_T2&gt;::value))&gt;::type* &lt;anonymous&gt; = 0]&#x27; at /build/source/build/_deps/gtest-src/googletest/include/gtest/gtest.h:1413:64,
    inlined from &#x27;virtual void {anonymous}::ChatSlots_ListsOnlyVerifyingSlots_Test::TestBody()&#x27; at /build/source/src/cpp/session/modules/chat/ChatSlotsTests.cpp:312:4:
/nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/basic_string.h:1189:19: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
 1189 |         size_type __sz = _M_string_length;
      |                   ^~~~
[100%] Linking CXX executable rsession
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::grammar::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [src/cpp/session/CMakeFiles/rsession.dir/build.make:5016: src/cpp/session/rsession] Error 1
make[1]: *** [CMakeFiles/Makefile2:1647: src/cpp/session/CMakeFiles/rsession.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
