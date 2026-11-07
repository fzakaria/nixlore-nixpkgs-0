From: "Allsimon" <Allsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.buildMavenPackage: enable strictDeps and __structuredAttrs by default
Date: Sat, 07 Nov 2026 15:18:33 +0000
Message-ID: <581565.c6708873756@nixpkgs.nixlore.dev>
In-Reply-To: <581565@nixpkgs.nixlore.dev>
References: <581565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581565#issuecomment-6708873756
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581565`
Commit: `344a62e67647057f268757bc91c91ef0fb63f529`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ghidra-extensions.ghidra-delinker-extension
- warpgate

  :white_check_mark: 76 packages built:

- anyk
- apgdiff
- asciidoc-full
- asciidoc-full-with-plugins
- authentik
- authentik-outposts.ldap
- authentik-outposts.proxy
- authentik-outposts.radius
- bytecode-viewer
- certificate-ripper
- cfr
- checkstyle
- clevis
- commafeed
- cratedb
- cryptomator
- cryptomator-cli
- dependency-track
- digital
- disorderfs
- exificient
- filius
- fop
- forge-mtg
- gephi
- global-platform-pro
- gol
- gpsbabel-gui
- h2
- hal-hardware-analyzer
- igraph_0
- java-language-server
- jaxodraw
- jchempaint
- jmc2obj
- jol
- joularjx
- jsign
- jugglinglab
- rep (kakounePlugins.rep)
- kotlin-interactive-shell
- lemminx
- luksmeta
- mariadb-connector-java
- megabasterd
- miktex
- mmj2
- mvnd
- ns-usbloader
- nzbhydra2
- open-pdf-sign
- openapi-generator-cli
- openrefine
- pdfsam-basic
- polyglot
- protege
- python313Packages.paperless-ngx-erechnung
- python314Packages.paperless-ngx-erechnung
- quark-goldleaf
- s3proxy
- scenebuilder
- schemaspy
- slipstream
- sonar-scanner-cli
- sonar-scanner-cli-minimal
- sonarlint-ls
- sportstracker
- sqlline
- swagger-codegen3
- tabula-java
- tang
- tika
- trimmomatic
- tuxguitar
- vatprism
- zxing

---

ghidra-extensions.ghidra-delinker-extension
<pre>  			new Option(OPTION_GROUP_RELOCATIONS, OPTION_TRIM_SUPERFLUOUS_RELATIVEPC, true),
  			^
  /build/source/src/main/java/ghidra/app/util/DropDownOption.java:45: error: method does not override or implement a method from a supertype
  	@Override
  	^
  1 error
  18 warnings

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.8.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 21s
3 actionable tasks: 3 executed</pre>

warpgate
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (3268) panicked at /build/warpgate-0.30.4-vendor/source-registry-0/aws-lc-sys-0.46.0/builder/main.rs:746:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
