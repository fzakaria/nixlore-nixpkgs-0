From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ant: restore JDK detection in launcher
Date: Fri, 27 Nov 2026 21:32:53 +0000
Message-ID: <593503.c7228542002@nixpkgs.nixlore.dev>
In-Reply-To: <593503@nixpkgs.nixlore.dev>
References: <593503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593503#issuecomment-7228542002
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593503 --package dayon --package jdepend --package sweethome3d-furniture-editor --package jetbrains.jcef --package mkgmap --package libreoffice-qt-stable --package java-service-wrapper --package i2p --package sweethome3d --package jasmin --package validator-nu --package jogl --package dataexplorer --package jing-trang --package python3Packages.jpype1 --package hexgui --package peergos --package jffi --package pattypan --package abcl --package wpcleaner --package textidote --package gogui --package jailer --package mysql_jdbc --package axis2 --package polymake --package ili2c --package tvbrowser --package javacc --package davmail --package disnix-web-service --package arduino-core-unwrapped --package freetts --package jedit --package mkgmap-splitter --package libreoffice-stable --package sleuthkit --package jna --package projectlibre --package kawa --package ant --package sweethome3d-textures-editor --package domination --package java-cup --package rtg-tools --package calcoo --package freemind --package jython --package brmodelo --package jameica --package jpsxdec --package jetbrains.jcef-21`
Commit: `1b1a5da89a42de8335f523bd6dca23044b4ba134`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- textidote

  ✅ 52 packages built:

- jasmin
- java-service-wrapper
- abcl
- jython
- hexgui
- jpsxdec
- disnix-web-service
- kawa
- mysql_jdbc
- java-cup
- arduino-core-unwrapped
- calcoo
- projectlibre
- dayon
- python3Packages.jpype1
- sleuthkit
- jdepend
- ant
- sweethome3d-furniture-editor
- sweethome3d-textures-editor
- sweethome3d
- tvbrowser
- wpcleaner
- jna
- i2p
- jameica
- rtg-tools
- ili2c
- brmodelo
- axis2
- freemind
- jing-trang
- jffi
- freetts
- gogui
- jogl
- jedit
- javacc
- jetbrains.jcef-21
- mkgmap
- mkgmap-splitter
- domination
- jailer
- davmail
- pattypan
- polymake
- validator-nu
- dataexplorer
- peergos
- libreoffice-stable
- jetbrains.jcef
- libreoffice-qt-stable

---

textidote
<pre>    [junit] Testsuite: ca.uqac.lif.textidote.rules.CheckSubsectionSizeTest
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.876 sec
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.876 sec
    [junit]
    [junit] Running ca.uqac.lif.textidote.rules.CheckSubsectionsTest
    [junit] Testsuite: ca.uqac.lif.textidote.rules.CheckSubsectionsTest
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.451 sec
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.451 sec
    [junit]
[junitreport] Processing /build/textidote-populated-src-0.8.3/tests/junit/TESTS-TestSuites.xml to /tmp/null727928968
[junitreport] Loading stylesheet file:/nix/store/hlrwc8iysdbdigzmnmnwm73bn65p8206-ant-1.10.18/share/ant/lib/ant-junit.jar!/org/apache/tools/ant/taskdefs/optional/junit/xsl/junit-frames.xsl
[junitreport] Transform time: 3061ms
[junitreport] Deleting: /tmp/null727928968
[jacoco:report] Loading execution data file /build/textidote-populated-src-0.8.3/tests/junit/jacoco.exec
[jacoco:report] Writing bundle &#x27;TeXtidote&#x27; with 47 classes

BUILD FAILED
/build/textidote-populated-src-0.8.3/build.xml:340: if=test.failed

Total time: 4 minutes 15 seconds</pre>
