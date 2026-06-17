From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11{, -headless}: fix UB in markOop
Date: Wed, 17 Jun 2026 09:03:22 +0000
Message-ID: <532394.c4727941346@nixpkgs.nixlore.dev>
In-Reply-To: <532394@nixpkgs.nixlore.dev>
References: <532394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532394#issuecomment-4727941346
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532394`
Commit: `f4abb6480092b04b2c73455e71ba434e0c12b8bb`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- envoy
- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda
- textidote

  :white_check_mark: 102 packages built:

- aeron
- aeron-cpp
- apache-directory-server
- armitage
- atlassian-plugin-sdk
- cassandra (cassandra_4)
- charles4
- conduktor
- corretto11 (javaPackages.compiler.corretto11)
- dafny
- eclair
- elasticsearch (elasticsearch7)
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-kuromoji
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.analysis-smartcn
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- fastdds
- fiji
- gephi
- global-platform-pro
- gremlin-console
- gremlin-server
- hadoop_3_3
- hbase (hbase2, hbase_2_6)
- hbase3 (hbase_3_0)
- hbase_2_4
- hbase_2_5
- hdos
- janusgraph
- jdk11 (javaPackages.compiler.openjdk11, openjdk11)
- jdk11_headless (openjdk11_headless)
- jibri
- jigasi
- jogl
- jprofiler
- jre11_minimal
- kawa
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- logstash (logstash7)
- logstash7-oss
- modelio
- nifi
- pdfstudio2021
- perlPackages.NetZooKeeper (perl5Packages.NetZooKeeper)
- processing
- protege
- protege-distribution
- python313Packages.adb-enhanced
- python314Packages.adb-enhanced
- rundeck-cli
- structorizer
- tests.pkgs-lib.formats-tests
- tests.pkgs-lib.java-properties.jdk11
- weka
- zkfuse
- zookeeper
- zookeeper_mt

---

textidote
<pre>    [junit] Testsuite: ca.uqac.lif.textidote.rules.CheckSubsectionSizeTest
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.151 sec
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.151 sec
    [junit]
    [junit] Running ca.uqac.lif.textidote.rules.CheckSubsectionsTest
    [junit] Testsuite: ca.uqac.lif.textidote.rules.CheckSubsectionsTest
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.145 sec
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.145 sec
    [junit]
[junitreport] Processing /build/textidote-populated-src-0.8.3/tests/junit/TESTS-TestSuites.xml to /tmp/null1920349658
[junitreport] Loading stylesheet file:/nix/store/sbhr9zz035mvhjc2jc8i3sz0c4gqd1ya-ant-1.10.17/share/ant/lib/ant-junit.jar!/org/apache/tools/ant/taskdefs/optional/junit/xsl/junit-frames.xsl
[junitreport] Transform time: 696ms
[junitreport] Deleting: /tmp/null1920349658
[jacoco:report] Loading execution data file /build/textidote-populated-src-0.8.3/tests/junit/jacoco.exec
[jacoco:report] Writing bundle &#x27;TeXtidote&#x27; with 47 classes

BUILD FAILED
/build/textidote-populated-src-0.8.3/build.xml:340: if=test.failed

Total time: 1 minute 33 seconds</pre>
