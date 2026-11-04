From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk: fix cross compiling
Date: Wed, 04 Nov 2026 22:31:09 +0000
Message-ID: <583311.c6643808989@nixpkgs.nixlore.dev>
In-Reply-To: <583311@nixpkgs.nixlore.dev>
References: <583311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583311#issuecomment-6643808989
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583311 --additional-package pkgsCross.aarch64-multiplatform.jdk17 --additional-package pkgsCross.aarch64-multiplatform.jdk11 --additional-package pkgsCross.aarch64-multiplatform-musl.jdk25 --additional-package pkgsCross.aarch64-multiplatform.jdk21 --additional-package pkgsCross.aarch64-multiplatform.jdk25 --additional-package pkgsCross.aarch64-multiplatform-musl.jdk17 --additional-package pkgsCross.aarch64-multiplatform-musl.jdk21 --additional-package pkgsCross.aarch64-multiplatform.jdk8 --skip-package python314Packages.adb-enhanced --skip-package python314Packages.databricks-connect --skip-package envoy --skip-package python313Packages.adb-enhanced --skip-package python313Packages.databricks-connect --skip-package-regex ^mathematica`
Commit: `50b807e3c0ffa2ba4173a08036add01f9a330b57`

---
### `x86_64-linux`

  ⏩ 11 packages marked as broken and skipped:

- elasticsearch
- elasticsearch7
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-kuromoji
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.analysis-smartcn
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard

  ✅ 182 packages built:

- charles3
- e-imzo
- elasticmq-server-bin
- fastdds
- fiji
- freemind
- freetts
- galen
- cfr
- gephi
- atlassian-plugin-sdk
- gremlin-console
- gremlin-server
- groove
- global-platform-pro
- hadoop2
- hbase (hbase2, hbase_2_6)
- hbase3 (hbase_3_0)
- hbase_2_4
- hbase_2_5
- hdos
- dbus_java
- ili2c
- jasmin
- java-cup
- hadoop_3_3
- jdk11 (javaPackages.compiler.openjdk11, openjdk11)
- janusgraph
- jdk8 (javaPackages.compiler.openjdk8, jre8, openjdk8)
- javacc
- corretto11 (javaPackages.compiler.corretto11)
- jdepend
- jdk8_headless (jre8_headless, openjdk8_headless)
- jdk11_headless (openjdk11_headless)
- jing-trang
- jmol
- jprofiler
- jpexs
- jflap
- jquake
- jre11_minimal
- jpsxdec
- jxplorer
- kawa
- apache-directory-server
- aeron-cpp
- cassandra (cassandra_4)
- charles4
- dirbuster
- disnix-web-service
- astral
- brmodelo
- drip
- domination
- dafny
- armitage
- gdlauncher-carbon
- adoptopenjdk-icedtea-web
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.libretro-genplus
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
- libmatthew_java
- androidenv.androidPkgs.tools
- kodiPackages.libretro-gw
- kodiPackages.archive_tool
- linuxKernel.packages.linux_6_1.virtualbox
- kodiPackages.kodi-platform
- kodiPackages.libretro-mgba
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxKernel.packages.linux_7_2.virtualbox
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- jupyter-all
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_3.virtualbox)
- logstash (logstash7)
- logstash7-oss
- kodiPackages.libretro-nestopia
- minecraftServers.vanilla-1-10
- minecraftServers.vanilla-1-11
- minecraftServers.vanilla-1-13
- minecraftServers.vanilla-1-12
- minecraftServers.vanilla-1-14
- minecraftServers.vanilla-1-15
- minecraftServers.vanilla-1-2
- minecraftServers.vanilla-1-3
- minecraftServers.vanilla-1-4
- minecraftServers.vanilla-1-5
- minecraftServers.vanilla-1-6
- minecraftServers.vanilla-1-16
- kodi-wayland
- minecraftServers.vanilla-1-7
- minecraftServers.vanilla-1-8
- minecraftServers.vanilla-1-9
- mercury
- monosat
- mozart2
- nifi
- modelio
- noriskclient-launcher
- notmuch-bower
- munin
- pandora-launcher
- perlPackages.InlineJava (perl5Packages.InlineJava)
- opentsdb
- perlPackages.NetZooKeeper (perl5Packages.NetZooKeeper)
- pdfstudio2021
- modrinth-app
- kodi (kodiPackages.kodi)
- kodiPackages.joystick
- pmd
- portablemc
- protege
- protege-distribution
- kodiPackages.libretro-2048
- kodi-gbm
- roomeqwizard
- rundeck-cli
- scala-runners
- python314Packages.monosat
- scalafix
- kodiPackages.iagl
- structorizer
- slipstream
- tests.pkgs-lib.java-properties.jdk11
- tlaplus
- textidote
- python313Packages.monosat
- kodiPackages.a4ksubtitles
- virtualbox
- virtualboxKvm
- virtualboxWithExtpack
- visual-paradigm-ce
- diffoscope
- xadrian
- xmage
- zookeeper
- zookeeper_mt
- xmloscopy
- kodiPackages.inputstream-rtmp
- weka
- virtualboxHardened
- kodiPackages.invidious
- linuxKernel.packages.linux_6_12.virtualbox
- virtualboxHeadless
- tests.pkgs-lib.formats-tests
- udig
- prismlauncher
- kodiPackages.libretro
- pkgsCross.aarch64-multiplatform.jdk21
- pkgsCross.aarch64-multiplatform.jdk17
- pkgsCross.aarch64-multiplatform-musl.jdk17
- androidenv.test-suite
- pkgsCross.aarch64-multiplatform.jdk11
- pkgsCross.aarch64-multiplatform.jdk8
- kodiPackages.libretro-fuse
- pkgsCross.aarch64-multiplatform-musl.jdk21
- pkgsCross.aarch64-multiplatform.jdk25
- pkgsCross.aarch64-multiplatform-musl.jdk25
