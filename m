From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrosion: 0.5.2 -> 0.6.1
Date: Sun, 23 Nov 2025 21:58:37 +0000
Message-ID: <464381.c3568375571@nixpkgs.nixlore.dev>
In-Reply-To: <464381@nixpkgs.nixlore.dev>
References: <464381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464381#issuecomment-3568375571
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464381`
Commit: `5e1813b488fc7fbf96faf80e13266aed1d9cded6`

---
### `x86_64-linux`

  :x: 112 packages failed to build:

- kdePackages.akonadi-calendar
- kdePackages.akonadi-calendar-tools
- kdePackages.akonadi-calendar-tools.debug
- kdePackages.akonadi-calendar-tools.dev
- kdePackages.akonadi-calendar-tools.devtools
- kdePackages.akonadi-calendar.debug
- kdePackages.akonadi-calendar.dev
- kdePackages.akonadi-calendar.devtools
- kdePackages.akonadi-import-wizard
- kdePackages.akonadi-import-wizard.debug
- kdePackages.akonadi-import-wizard.dev
- kdePackages.akonadi-import-wizard.devtools
- kdePackages.akonadi-search
- kdePackages.akonadi-search.debug
- kdePackages.akonadi-search.dev
- kdePackages.akonadi-search.devtools
- kdePackages.akonadiconsole
- kdePackages.akonadiconsole.debug
- kdePackages.akonadiconsole.dev
- kdePackages.akonadiconsole.devtools
- kdePackages.akregator
- kdePackages.akregator.debug
- kdePackages.akregator.dev
- kdePackages.akregator.devtools
- kdePackages.angelfish
- kdePackages.angelfish.debug
- kdePackages.angelfish.dev
- kdePackages.angelfish.devtools
- kdePackages.calendarsupport
- kdePackages.calendarsupport.debug
- kdePackages.calendarsupport.dev
- kdePackages.calendarsupport.devtools
- kdePackages.eventviews
- kdePackages.eventviews.debug
- kdePackages.eventviews.dev
- kdePackages.eventviews.devtools
- kdePackages.grantlee-editor
- kdePackages.grantlee-editor.debug
- kdePackages.grantlee-editor.dev
- kdePackages.grantlee-editor.devtools
- kdePackages.incidenceeditor
- kdePackages.incidenceeditor.debug
- kdePackages.incidenceeditor.dev
- kdePackages.incidenceeditor.devtools
- kdePackages.kaddressbook
- kdePackages.kaddressbook.debug
- kdePackages.kaddressbook.dev
- kdePackages.kaddressbook.devtools
- kdePackages.kdepim-addons
- kdePackages.kdepim-addons.debug
- kdePackages.kdepim-addons.dev
- kdePackages.kdepim-addons.devtools
- kdePackages.kdepim-runtime
- kdePackages.kdepim-runtime.debug
- kdePackages.kdepim-runtime.dev
- kdePackages.kdepim-runtime.devtools
- kdePackages.kmail
- kdePackages.kmail.debug
- kdePackages.kmail.dev
- kdePackages.kmail.devtools
- kdePackages.kontact
- kdePackages.kontact.debug
- kdePackages.kontact.dev
- kdePackages.kontact.devtools
- kdePackages.korganizer
- kdePackages.korganizer.debug
- kdePackages.korganizer.dev
- kdePackages.korganizer.devtools
- kdePackages.libgravatar
- kdePackages.libgravatar.debug
- kdePackages.libgravatar.dev
- kdePackages.libgravatar.devtools
- kdePackages.libksieve
- kdePackages.libksieve.debug
- kdePackages.libksieve.dev
- kdePackages.libksieve.devtools
- kdePackages.mailcommon
- kdePackages.mailcommon.debug
- kdePackages.mailcommon.dev
- kdePackages.mailcommon.devtools
- kdePackages.mailimporter
- kdePackages.mailimporter.debug
- kdePackages.mailimporter.dev
- kdePackages.mailimporter.devtools
- kdePackages.mbox-importer
- kdePackages.mbox-importer.debug
- kdePackages.mbox-importer.dev
- kdePackages.mbox-importer.devtools
- kdePackages.merkuro
- kdePackages.merkuro.debug
- kdePackages.merkuro.dev
- kdePackages.merkuro.devtools
- kdePackages.messagelib
- kdePackages.messagelib.debug
- kdePackages.messagelib.dev
- kdePackages.messagelib.devtools
- kdePackages.pim-data-exporter
- kdePackages.pim-data-exporter.debug
- kdePackages.pim-data-exporter.dev
- kdePackages.pim-data-exporter.devtools
- kdePackages.pim-sieve-editor
- kdePackages.pim-sieve-editor.debug
- kdePackages.pim-sieve-editor.dev
- kdePackages.pim-sieve-editor.devtools
- kdePackages.pimcommon
- kdePackages.pimcommon.debug
- kdePackages.pimcommon.dev
- kdePackages.pimcommon.devtools
- kdePackages.zanshin
- kdePackages.zanshin.debug
- kdePackages.zanshin.dev
- kdePackages.zanshin.devtools

  :white_check_mark: 19 packages built:

- ccextractor
- chewing-editor
- corrosion
- fcitx5-chewing
- hime
- ibus-engines.chewing
- intiface-central
- intiface-central.debug
- intiface-central.pubcache
- libchewing
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- maliit-keyboard
- netdata
- netdataCloud
- taskwarrior3

---

Error logs: `x86_64-linux`

kdePackages.akonadi-search
<pre>[56/106] Building CXX object akonadiplugin/CMakeFiles/akonadi_search_plugin.dir/akonadiplugin_indexer_debug.cpp.o
[58/106] Copying byproducts `libhtmlparser.a` to /build/akonadi-search-25.08.3/build/lib
[59/106] Building CXX object agent/CMakeFiles/akonadi_html_to_text.dir/akonadi_html_to_text_autogen/mocs_compilation.cpp.o
cc1plus: warning: /build/akonadi-search-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/htmlparser/src: No such file or directory [-Wmissing-include-dirs]
[60/106] Building CXX object agent/CMakeFiles/akonadi_html_to_text.dir/htmltotext.cpp.o
FAILED: [code=1] agent/CMakeFiles/akonadi_html_to_text.dir/htmltotext.cpp.o
/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ -DHAS_HTMLPARSER -DKCOREADDONS_LIB -DKF_DEPRECATED_WARNINGS_SINCE=0x70000 -DKF_DISABLE_DEPRECATED_BEFORE_AND_AT=0x61000 -DQT_CORE_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x70000 -DQT_DISABLE_DEPRECATED_BEFORE=0x60a00 -DQT_GUI_LIB -DQT_NO_CAST_FROM_ASCII -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_CAST_TO_ASCII -DQT_NO_CONTEXTLESS_CONNECT -DQT_NO_DEBUG -DQT_NO_FOREACH -DQT_NO_KEYWORDS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_NO_URL_CAST_FROM_STRING -DQT_STRICT_ITERATORS -DQT_USE_QSTRINGBUILDER -DTRANSLATION_DOMAIN=\&quot;akonadi_search\&quot; -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -I/build/akonadi-search-25.08.3/build/agent -I/build/akonadi-search-25.08.3/agent -I/build/akonadi-search-25.08.3/build/agent/akonadi_html_to_text_autogen/include -I/build/akonadi-search-25.08.3 -I/build/akonadi-search-25.08.3/core -I/build/akonadi-search-25.08.3/build/core -I/build/akonadi-search-25.08.3/xapian -I/build/akonadi-search-25.08.3/build/xapian -I/build/akonadi-search-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/htmlparser/src -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/include/QtCore -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/mkspecs/linux-g++ -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/include/QtGui -isystem /nix/store/cb3i8m86fxhdn69aashmwp2vb9pj69d6-kcoreaddons-6.20.0-dev/include/KF6/KCoreAddons -isystem /nix/store/2xz0g0j921hjsckj6fi7ilgc8lmm3c5w-ki18n-6.20.0-dev/include/KF6/KI18n -fno-operator-names -Wall -Wextra -Wcast-align -Wchar-subscripts -Wformat-security -Wno-long-long -Wpointer-arith -Wundef -Wnon-virtual-dtor -Woverloaded-virtual -Werror=return-type -Werror=init-self -Werror=undef -Wvla -Wdate-time -Wsuggest-override -Wlogical-op -pedantic -Wzero-as-null-pointer-constant -Wmissing-include-dirs -fdiagnostics-color=always -fexceptions -fexceptions -O3 -DNDEBUG -std=gnu++20 -fvisibility=hidden -fvisibility-inlines-hidden -fPIC -MD -MT agent/CMakeFiles/akonadi_html_to_text.dir/htmltotext.cpp.o -MF agent/CMakeFiles/akonadi_html_to_text.dir/htmltotext.cpp.o.d -o agent/CMakeFiles/akonadi_html_to_text.dir/htmltotext.cpp.o -c /build/akonadi-search-25.08.3/agent/htmltotext.cpp
cc1plus: warning: /build/akonadi-search-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/htmlparser/src: No such file or directory [-Wmissing-include-dirs]
/build/akonadi-search-25.08.3/agent/htmltotext.cpp:19:10: fatal error: lib.rs.h: No such file or directory
   19 | #include &lt;lib.rs.h&gt;
      |          ^~~~~~~~~~
compilation terminated.
[61/106] Building CXX object akonadiplugin/CMakeFiles/akonadi_search_plugin.dir/searchplugin.cpp.o
[62/106] Building CXX object agent/CMakeFiles/akonadi_indexing_agent.dir/abstractindexer.cpp.o
[63/106] Building CXX object agent/CMakeFiles/akonadi_indexing_agent.dir/contactindexer.cpp.o
[64/106] Building CXX object agent/CMakeFiles/akonadi_indexing_agent.dir/emailindexer.cpp.o
[65/106] Building CXX object agent/CMakeFiles/akonadi_indexing_agent.dir/akonotesindexer.cpp.o
[66/106] Building CXX object agent/CMakeFiles/akonadi_indexing_agent.dir/calendarindexer.cpp.o
[67/106] Building CXX object agent/CMakeFiles/akonadi_indexing_agent.dir/agent.cpp.o
ninja: build stopped: subcommand failed.</pre>

kdePackages.angelfish
<pre>/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ -DBUILD_ADBLOCK -DKCOREADDONS_LIB -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_CAST_FROM_ASCII -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_CAST_TO_ASCII -DQT_NO_DEBUG -DQT_NO_FOREACH -DQT_NO_KEYWORDS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_NO_URL_CAST_FROM_STRING -DQT_OPENGL_LIB -DQT_POSITIONING_LIB -DQT_QMLINTEGRATION_LIB -DQT_QMLMETA_LIB -DQT_QMLMODELS_LIB -DQT_QMLWORKERSCRIPT_LIB -DQT_QML_LIB -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_SQL_LIB -DQT_STRICT_ITERATORS -DQT_SVG_LIB -DQT_USE_QSTRINGBUILDER -DQT_WEBCHANNELQUICK_LIB -DQT_WEBCHANNEL_LIB -DQT_WEBENGINECORE_LIB -DQT_WEBENGINEQUICK_LIB -DQT_WIDGETS_LIB -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -I/build/angelfish-25.08.3/build/src -I/build/angelfish-25.08.3/src -I/build/angelfish-25.08.3/build/src/angelfish_autogen/include -I/build/angelfish-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/angelfish-adblock/src -I/build/angelfish-25.08.3/build -I/build/angelfish-25.08.3/lib -I/build/angelfish-25.08.3/build/lib -I/build/angelfish-25.08.3/build/src/settings -I/build/angelfish-25.08.3/src/settings -isystem /nix/store/3mkqg5xjpwynrql9w5lrnw1vsf0j5pgm-qtdeclarative-6.10.0/include/QtQml -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/include/QtCore -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/mkspecs/linux-g++ -isystem /nix/store/3mkqg5xjpwynrql9w5lrnw1vsf0j5pgm-qtdeclarative-6.10.0/include/QtQmlIntegration -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/include/QtNetwork -isystem /nix/store/3mkqg5xjpwynrql9w5lrnw1vsf0j5pgm-qtdeclarative-6.10.0/include/QtQuick -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/include/QtGui -isystem /nix/store/3mkqg5xjpwynrql9w5lrnw1vsf0j5pgm-qtdeclarative-6.10.0/include/QtQmlMeta -isystem /nix/store/3mkqg5xjpwynrql9w5lrnw1vsf0j5pgm-qtdeclarative-6.10.0/include/QtQmlModels -isystem /nix/store/3mkqg5xjpwynrql9w5lrnw1vsf0j5pgm-qtdeclarative-6.10.0/include/QtQmlWorkerScript -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/include/QtOpenGL -isystem /nix/store/3mkqg5xjpwynrql9w5lrnw1vsf0j5pgm-qtdeclarative-6.10.0/include/QtQuickControls2 -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/include/QtSql -isystem /nix/store/yg4dqvzs91ikazzf1av7qlj0hryjs24c-qtsvg-6.10.0/include/QtSvg -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/include/QtWidgets -isystem /nix/store/m1ax7psgs8aqvj48w7gs0flyi7lp2viy-qtwebengine-6.10.0/include/QtWebEngineCore -isystem /nix/store/wkx5va7fg9kznaljbbkpp6rlzgv1zqw1-qtwebchannel-6.10.0/include/QtWebChannel -isystem /nix/store/lqj66210jarkqhnlvif8j1rpg29j8m50-qtpositioning-6.10.0/include/QtPositioning -isystem /nix/store/m1ax7psgs8aqvj48w7gs0flyi7lp2viy-qtwebengine-6.10.0/include/QtWebEngineQuick -isystem /nix/store/wkx5va7fg9kznaljbbkpp6rlzgv1zqw1-qtwebchannel-6.10.0/include/QtWebChannelQuick -isystem /nix/store/2xz0g0j921hjsckj6fi7ilgc8lmm3c5w-ki18n-6.20.0-dev/include/KF6/KI18n -isystem /nix/store/cb3i8m86fxhdn69aashmwp2vb9pj69d6-kcoreaddons-6.20.0-dev/include/KF6/KCoreAddons -isystem /nix/store/0k6gi6pkb9kqr4f8i9jv56fmc2gn145l-kconfig-6.20.0-dev/include/KF6/KConfig -isystem /nix/store/0k6gi6pkb9kqr4f8i9jv56fmc2gn145l-kconfig-6.20.0-dev/include/KF6/KConfigCore -isystem /nix/store/0k6gi6pkb9kqr4f8i9jv56fmc2gn145l-kconfig-6.20.0-dev/include/KF6/KConfigGui -isystem /nix/store/15lfyxs55daph4hxxsrrbc86d1ryl7ig-kdbusaddons-6.20.0-dev/include/KF6/KDBusAddons -isystem /nix/store/6imjccyx1961dbywrp4jq3m2lhqbmwq5-qtbase-6.10.0/include/QtDBus -isystem /nix/store/1s26mhb6yfcziv58xxl1x6gvihzshj78-kwindowsystem-6.20.0-dev/include/KF6/KWindowSystem -isystem /nix/store/z144r9cbia9r9mcwxh17vlvsx6rqz5ax-kcrash-6.20.0-dev/include/KF6/KCrash -isystem /nix/store/iy9y2z13k8avbwlwj8sh278sy55gys0x-qcoro-0.12.0-dev/include/qcoro6 -isystem /nix/store/iy9y2z13k8avbwlwj8sh278sy55gys0x-qcoro-0.12.0-dev/include/qcoro6/qcoro -isystem /nix/store/iy9y2z13k8avbwlwj8sh278sy55gys0x-qcoro-0.12.0-dev/include/qcoro6/QCoro -isystem /nix/store/c8zgy478sjahh53rcp16f7grmvafs569-knotifications-6.20.0-dev/include/KF6/KNotifications -isystem /nix/store/5rz5s6l3c4rhjkrrch13189kzy450g94-futuresql-0.1.1/include/FutureSQL6 -fno-operator-names -Wall -Wextra -Wcast-align -Wchar-subscripts -Wformat-security -Wno-long-long -Wpointer-arith -Wundef -Wnon-virtual-dtor -Woverloaded-virtual -Werror=return-type -Werror=init-self -Werror=undef -Wvla -Wdate-time -Wsuggest-override -Wlogical-op -pedantic -Wzero-as-null-pointer-constant -Wmissing-include-dirs -fdiagnostics-color=always -fexceptions -fcoroutines -O3 -DNDEBUG -std=c++20 -fvisibility=hidden -fvisibility-inlines-hidden -fPIC -MD -MT src/CMakeFiles/angelfish.dir/adblockfilterlistsmodel.cpp.o -MF src/CMakeFiles/angelfish.dir/adblockfilterlistsmodel.cpp.o.d -o src/CMakeFiles/angelfish.dir/adblockfilterlistsmodel.cpp.o -c /build/angelfish-25.08.3/src/adblockfilterlistsmodel.cpp
cc1plus: warning: /build/angelfish-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/angelfish-adblock/src: No such file or directory [-Wmissing-include-dirs]
In file included from /build/angelfish-25.08.3/src/adblockfilterlistsmodel.cpp:8:
/build/angelfish-25.08.3/src/adblockurlinterceptor.h:13:10: fatal error: adblock.rs.h: No such file or directory
   13 | #include &lt;adblock.rs.h&gt;
      |          ^~~~~~~~~~~~~~
compilation terminated.
[165/199] Building CXX object src/CMakeFiles/angelfish.dir/angelfish_autogen/mocs_compilation.cpp.o
cc1plus: warning: /build/angelfish-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/angelfish-adblock/src: No such file or directory [-Wmissing-include-dirs]
[166/199] Building CXX object src/CMakeFiles/angelfish.dir/adblockfilterlistsmanager.cpp.o
cc1plus: warning: /build/angelfish-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/angelfish-adblock/src: No such file or directory [-Wmissing-include-dirs]
[167/199] Building CXX object src/CMakeFiles/angelfish.dir/webappmanager.cpp.o
cc1plus: warning: /build/angelfish-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/angelfish-adblock/src: No such file or directory [-Wmissing-include-dirs]
[168/199] Building CXX object src/CMakeFiles/angelfish.dir/downloadsmodel.cpp.o
cc1plus: warning: /build/angelfish-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/angelfish-adblock/src: No such file or directory [-Wmissing-include-dirs]
[169/199] Building CXX object src/CMakeFiles/angelfish.dir/webappcreator.cpp.o
cc1plus: warning: /build/angelfish-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/angelfish-adblock/src: No such file or directory [-Wmissing-include-dirs]
[170/199] Building CXX object src/CMakeFiles/angelfish.dir/main.cpp.o
cc1plus: warning: /build/angelfish-25.08.3/build/cargo/build/x86_64-unknown-linux-gnu/cxxbridge/angelfish-adblock/src: No such file or directory [-Wmissing-include-dirs]
ninja: build stopped: subcommand failed.</pre>
