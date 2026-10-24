From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: 8.14.4 -> 8.14.6, 9.8.0 -> 9.8.2
Date: Sat, 24 Oct 2026 13:39:15 +0000
Message-ID: <577697.c6384900727@nixpkgs.nixlore.dev>
In-Reply-To: <577697@nixpkgs.nixlore.dev>
References: <577697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577697#issuecomment-6384900727
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577697 --package processing --package keycloak.passthru.plugins.apple-identity-provider-keycloak --package runelite --package velocity --package mindustry --package signal-cli --package slimevr-server --package openjfx --package gradle-dependency-tree-diff --package ramus --package pdftk --package shattered-pixel-dungeon --package keyboard-layout-editor --package jmeter --package marytts --package simple-binary-encoding --package keyguard --package pkl-lsp --package modrinth-app-unwrapped --package apkeditor.passthru.deps.jcommand --package quarkdown --package ghidra-extensions.kaiju --package groovy-language-server --package apksigner --package cie-middleware-linux --package ghidra-extensions.reva --package key --package smithy-cli --package smithy-language-server --package stirling-pdf --package pkl --package freeplane --package jspecify --package java-hamcrest --package plantuml --package animeko --package jadx --package ed-odyssey-materials-helper --package schildi-revenge --package umple --package bandcamp-collection-downloader --package gaiasky --package ghidra-extensions.ghidra-delinker-extension --package keyspersecond --package nextflow --package json2cdn --package pakku --package apkeditor.passthru.deps.arsclib --package structurizr-cli --package rush-lyrics --package freerouting --package coulomb --package apkeditor.passthru.deps.smali --package scenic-view --package traccar --package alda --package jabref --package libeufin --package rhino --package armitage --package ghidra --package ktfmt --package hyphanet --package atlauncher --package mucommander --package fastddsgen`
Commit: `f8fe06e0007ed38ae23529d4bdafd1838252bf58`

---
### `x86_64-linux`

  ✅ 65 packages built:

- apkeditor.passthru.deps.arsclib
- alda
- apkeditor.passthru.deps.jcommand
- apksigner
- ghidra
- ghidra-extensions.reva
- apkeditor.passthru.deps.smali
- gradle-dependency-tree-diff
- groovy-language-server
- hyphanet
- fastddsgen
- ghidra-extensions.ghidra-delinker-extension
- java-hamcrest
- ghidra-extensions.kaiju
- json2cdn
- coulomb
- jspecify
- keyboard-layout-editor
- cie-middleware-linux
- bandcamp-collection-downloader
- keyspersecond
- keycloak.passthru.plugins.apple-identity-provider-keycloak
- marytts
- atlauncher
- libeufin
- ktfmt
- jmeter
- key
- mucommander
- keyguard
- pdftk
- pakku
- plantuml
- armitage
- pkl
- ramus
- processing
- rhino
- runelite
- gaiasky
- freeplane
- shattered-pixel-dungeon
- signal-cli
- simple-binary-encoding
- slimevr-server
- scenic-view
- freerouting
- schildi-revenge
- smithy-language-server
- pkl-lsp
- nextflow
- rush-lyrics
- structurizr-cli
- smithy-cli
- umple
- jabref
- velocity
- stirling-pdf
- quarkdown
- ed-odyssey-materials-helper
- openjfx
- traccar
- modrinth-app-unwrapped
- mindustry
- jadx

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- keyguard
- schildi-revenge

  ✅ 59 packages built:

- apkeditor.passthru.deps.jcommand
- cie-middleware-linux
- apkeditor.passthru.deps.arsclib
- alda
- apkeditor.passthru.deps.smali
- fastddsgen
- apksigner
- bandcamp-collection-downloader
- atlauncher
- freeplane
- ed-odyssey-materials-helper
- armitage
- gradle-dependency-tree-diff
- ghidra
- ghidra-extensions.kaiju
- ghidra-extensions.ghidra-delinker-extension
- groovy-language-server
- java-hamcrest
- json2cdn
- hyphanet
- jspecify
- ghidra-extensions.reva
- keyspersecond
- keycloak.passthru.plugins.apple-identity-provider-keycloak
- jmeter
- ktfmt
- marytts
- coulomb
- libeufin
- pdftk
- mucommander
- plantuml
- ramus
- pakku
- processing
- rhino
- runelite
- shattered-pixel-dungeon
- signal-cli
- simple-binary-encoding
- key
- slimevr-server
- rush-lyrics
- keyboard-layout-editor
- structurizr-cli
- smithy-language-server
- quarkdown
- umple
- smithy-cli
- velocity
- freerouting
- stirling-pdf
- traccar
- pkl
- nextflow
- openjfx
- jabref
- pkl-lsp
- jadx

---
### `aarch64-darwin`

  ❌ 41 packages failed to build:

- alda
- apkeditor.passthru.deps.arsclib
- apkeditor.passthru.deps.jcommand
- apkeditor.passthru.deps.smali
- apksigner
- armitage
- bandcamp-collection-downloader
- java-hamcrest
- fastddsgen
- ghidra
- jspecify
- key
- keyboard-layout-editor
- keyspersecond
- keycloak.passthru.plugins.apple-identity-provider-keycloak
- ktfmt
- jmeter
- marytts
- json2cdn
- freerouting
- pdftk
- libeufin
- groovy-language-server
- plantuml
- rhino
- simple-binary-encoding
- ghidra-extensions.kaiju
- nextflow
- structurizr-cli
- pkl-lsp
- smithy-language-server
- ghidra-extensions.ghidra-delinker-extension
- umple
- modrinth-app-unwrapped
- ghidra-extensions.reva
- pakku
- traccar
- stirling-pdf
- smithy-cli
- shattered-pixel-dungeon
- jadx

  ✅ 2 packages built:

- pkl
- signal-cli

---

keyguard
<pre>Execution failed for task &#x27;:common:compileKotlinDesktop&#x27; (registered in build file &#x27;common/build.gradle.kts&#x27;).
&gt; Could not resolve all files for configuration &#x27;:common:desktopCompileClasspath&#x27;.
   &gt; Could not find org.jetbrains.compose.desktop:desktop-jvm-linux-arm64:1.11.0-alpha02.
     Required by:
         project &#x27;:common&#x27;

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.8.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 3m 18s
31 actionable tasks: 31 executed</pre>

schildi-revenge
<pre>&gt; Could not resolve all files for configuration &#x27;:composeApp:desktopCompileClasspath&#x27;.
   &gt; Could not find org.jetbrains.compose.desktop:desktop-jvm-linux-arm64:1.12.1.
     Required by:
         project &#x27;:composeApp&#x27;

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.8.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 2m 37s
4 actionable tasks: 4 executed
Configuration cache entry discarded due to serialization error.</pre>

---
WARNING: Some logs were not included in this report: there were too many.
