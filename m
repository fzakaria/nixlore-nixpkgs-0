From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.5.3
Date: Mon, 02 Mar 2026 09:49:43 +0000
Message-ID: <474002.c3983288650@nixpkgs.nixlore.dev>
In-Reply-To: <474002@nixpkgs.nixlore.dev>
References: <474002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474002#issuecomment-3983288650
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

logs of the above failed build

nix log /nix/store/hq29cj8zx9j85vl9w2whqvk1fy5lzdyc-pkl-lsp-0.5.3.drv
```
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/75yd8xki6dqjm904frs8747m0p498ng1-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/tmp.xgNJIElzCV /build/source
/build/source
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8
Owner: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Issuer: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Serial number: 425ae064f0c82f2fe4ab7f2afd32a2c325963b35
Valid from: Mon Mar 02 09:47:12 UTC 2026 until: Tue Mar 03 09:47:12 UTC 2026
Certificate fingerprints:
	 SHA1: F4:00:61:9E:5C:56:E9:47:A1:DA:A0:68:13:52:04:0F:C1:21:20:CF
	 SHA256: 49:F4:4A:2B:82:FE:A6:C8:19:40:CE:91:41:5D:F6:26:BE:E5:96:B2:21:B2:E2:6E:E8:F4:56:4F:43:A5:1C:B7
Signature algorithm name: SHA256withRSA
Subject Public Key Algorithm: 2048-bit RSA key
Version: 3

Extensions: 

#1: ObjectId: 2.5.29.35 Criticality=false
AuthorityKeyIdentifier [
KeyIdentifier [
0000: 04 CC CB E0 14 7C D8 3D   36 AD D5 E1 9F 9E A1 1E  .......=6.......
0010: 75 59 55 6A                                        uYUj
]
]

#2: ObjectId: 2.5.29.19 Criticality=true
BasicConstraints:[
  CA:true
  PathLen: no limit
]

#3: ObjectId: 2.5.29.14 Criticality=false
SubjectKeyIdentifier [
KeyIdentifier [
0000: 04 CC CB E0 14 7C D8 3D   36 AD D5 E1 9F 9E A1 1E  .......=6.......
0010: 75 59 55 6A                                        uYUj
]
]

Trust this certificate? [no]:  Certificate was added to keystore
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8

Welcome to Gradle 9.3.1!

Here are the highlights of this release:
 - Test reporting improvements
 - Error and warning improvements
 - Build authoring improvements

For more details see https://docs.gradle.org/9.3.1/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 

[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

FAILURE: Build failed with an exception.

* Where:
Build file '/build/source/buildSrc/build.gradle.kts' line: 16

* What went wrong:
Plugin [id: 'org.gradle.kotlin.kotlin-dsl', version: '6.4.2'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.4.2')
  Searched in the following repositories:
    MavenRepo
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 15s
```
