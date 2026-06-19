From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Fri, 19 Jun 2026 09:46:12 +0000
Message-ID: <527061.c4750431323@nixpkgs.nixlore.dev>
In-Reply-To: <527061@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#issuecomment-4750431323
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527061`
Commit: `55597608fb18dac1f742cfbd8aa61b943d9569bc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nzbhydra2

  :white_check_mark: 80 packages built:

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
- ghidra-extensions.ghidra-delinker-extension
- global-platform-pro
- gol
- gpsbabel-gui
- h2
- hal-hardware-analyzer
- igraph_0
- java-language-server
- jaxodraw
- jmc2obj
- jol
- joularjx
- jsign
- jugglinglab
- rep (kakounePlugins.rep)
- keycloak-config-cli
- kotlin-interactive-shell
- lemminx
- luksmeta
- mariadb-connector-java
- megabasterd
- miktex
- mmj2
- mustang-cli
- mvnd
- nixpkgs-manual
- ns-usbloader
- open-pdf-sign
- openapi-generator-cli
- opendataloader-pdf
- openrefine
- pdfsam-basic
- polyglot
- protege
- quark-goldleaf
- runelite
- s3proxy
- scenebuilder
- schemaspy
- secp256k1-jdk
- slipstream
- sonar-scanner-cli
- sonar-scanner-cli-minimal
- sonarlint-ls
- sportstracker
- sqlline
- tabula-java
- tang
- tika
- trimmomatic
- tuxguitar
- vatprism
- verapdf
- verapdf-gui
- warpgate
- zxing

---

nzbhydra2
<pre>[ERROR] 	at org.apache.maven.cli.MavenCli.doMain(MavenCli.java:285)
[ERROR] 	at org.apache.maven.cli.MavenCli.main(MavenCli.java:207)
[ERROR] 	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
[ERROR] 	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
[ERROR] 	at org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced(Launcher.java:255)
[ERROR] 	at org.codehaus.plexus.classworlds.launcher.Launcher.launch(Launcher.java:201)
[ERROR] 	at org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode(Launcher.java:361)
[ERROR] 	at org.codehaus.plexus.classworlds.launcher.Launcher.main(Launcher.java:314)
[ERROR]
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException
[ERROR]
[ERROR] After correcting the problems, you can resume the build with the command
[ERROR]   mvn &lt;args&gt; -rf :core
</pre>
