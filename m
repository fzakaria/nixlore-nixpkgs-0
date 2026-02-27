From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Fri, 27 Feb 2026 15:03:59 +0000
Message-ID: <494791.c3973422988@nixpkgs.nixlore.dev>
In-Reply-To: <494791@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#issuecomment-3973422988
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux logs:

nix log /nix/store/0g86dly9gj758fizm5gnx9r76zl81p1d-pkl-0.31.0.drv
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sb6qkk703s4jbi2nqh864fqzp1dq534r-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/k9m5plfpglkd0lbr752w9p9f1df521xz-fix_kotlin_classpath.patch
patching file pkl-gradle/pkl-gradle.gradle.kts
applying patch /nix/store/rfbw6k2kj8csirllflfx4x3dd72lxw1g-disable_gradle_codegen_tests.patch
patching file pkl-gradle/src/test/kotlin/org/pkl/gradle/JavaCodeGeneratorsTest.kt
patching file pkl-gradle/src/test/kotlin/org/pkl/gradle/KotlinCodeGeneratorsTest.kt
applying patch /nix/store/jy8vyjjpcxdcn7r30ix2g3izli487921-disable_bad_tests.patch
patching file pkl-cli/src/test/kotlin/org/pkl/cli/CliEvaluatorTest.kt
Hunk #1 succeeded at 1583 (offset 86 lines).
applying patch /nix/store/rh58cvbdqcbp933iyam4dbqaich9w5gp-repair_org.msgpack-msgpack-core_lockfiles.patch
patching file pkl-commons-test/gradle.lockfile
patching file pkl-config-java/gradle.lockfile
patching file pkl-config-kotlin/gradle.lockfile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/tmp.L282IroFuf /build/source
/build/source
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8
Owner: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Issuer: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Serial number: 34b70f08fc4ab00b8b7a6dd574fe08322e208b89
Valid from: Fri Feb 27 14:27:32 UTC 2026 until: Sat Feb 28 14:27:32 UTC 2026
Certificate fingerprints:
	 SHA1: D4:E5:0C:07:BE:FC:60:42:FA:60:FB:7D:6B:7B:D9:7A:80:35:9F:26
	 SHA256: B6:56:61:9D:C0:02:30:FE:FF:AC:A7:70:38:D2:4E:FA:9A:66:E4:1D:67:45:12:7A:B3:BD:7E:AA:68:43:C6:22
Signature algorithm name: SHA256withRSA
Subject Public Key Algorithm: 2048-bit RSA key
Version: 3

Extensions: 

#1: ObjectId: 2.5.29.35 Criticality=false
AuthorityKeyIdentifier [
KeyIdentifier [
0000: 82 DD 9C 22 3C 2A AC 29   F8 EF BD 71 22 48 B7 E7  ..."<*.)...q"H..
0010: F6 03 E0 B0                                        ....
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
0000: 82 DD 9C 22 3C 2A AC 29   F8 EF BD 71 22 48 B7 E7  ..."<*.)...q"H..
0010: F6 03 E0 B0                                        ....
]
]

Trust this certificate? [no]:  Certificate was added to keystore
no configure script, doing nothing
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
Type-safe project accessors is an incubating feature.
> Task :buildSrc:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :buildSrc:generateExternalPluginSpecBuilders
> Task :buildSrc:extractPrecompiledScriptPluginPlugins
> Task :buildSrc:compilePluginsBlocks
> Task :buildSrc:generateScriptPluginAdapters
> Task :buildSrc:pluginDescriptors
> Task :buildSrc:processResources
> Task :buildSrc:generatePrecompiledScriptPluginAccessors
> Task :buildSrc:compileKotlin
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:26:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:35:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:52:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:67:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:77:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.

> Task :buildSrc:compileJava NO-SOURCE
> Task :buildSrc:compileGroovy NO-SOURCE
> Task :buildSrc:classes
> Task :buildSrc:jar
> Task :pkl-commons:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-executor:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-commons-cli:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-cli:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-parser:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-server:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-formatter:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-core:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-parser:compileKotlin SKIPPED
> Task :pkl-executor:compileKotlin SKIPPED
> Task :pkl-parser:workAroundKotlinGradlePluginBug
> Task :pkl-commons-cli:workAroundKotlinGradlePluginBug
> Task :pkl-server:workAroundKotlinGradlePluginBug
> Task :pkl-formatter:workAroundKotlinGradlePluginBug
> Task :pkl-cli:workAroundKotlinGradlePluginBug
> Task :pkl-executor:workAroundKotlinGradlePluginBug
> Task :pkl-cli:processResources NO-SOURCE
> Task :pkl-server:processResources NO-SOURCE
> Task :pkl-formatter:processResources NO-SOURCE
> Task :pkl-commons-cli:processResources
> Task :pkl-cli:sourcesJar
> Task :pkl-commons:compileKotlin
> Task :pkl-core:compileGeneratorKotlin
> Task :pkl-executor:compileJava
> Task :pkl-parser:compileJava
> Task :pkl-commons:workAroundKotlinGradlePluginBug
> Task :pkl-commons:processResources NO-SOURCE
> Task :pkl-core:processGeneratorResources
> Task :pkl-core:workAroundKotlinGradlePluginBug
> Task :pkl-core:processResources
> Task :pkl-core:compileKotlin SKIPPED
> Task :pkl-parser:processResources
> Task :pkl-parser:classes
> Task :pkl-parser:jar
> Task :pkl-formatter:compileKotlin
> Task :pkl-core:compileGeneratorJava NO-SOURCE
> Task :pkl-commons:compileJava NO-SOURCE
> Task :pkl-core:generatorClasses
> Task :pkl-commons:classes UP-TO-DATE
> Task :pkl-commons:jar
> Task :pkl-core:compileJava
> Task :pkl-formatter:compileJava NO-SOURCE
> Task :pkl-formatter:classes UP-TO-DATE
> Task :pkl-formatter:jar

> Task :pkl-core:compileJava
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :pkl-core:classes
> Task :pkl-core:jar
> Task :pkl-server:compileKotlin
> Task :pkl-commons-cli:compileKotlin
> Task :pkl-server:compileJava NO-SOURCE
> Task :pkl-server:classes UP-TO-DATE
> Task :pkl-server:jar
> Task :pkl-commons-cli:compileJava NO-SOURCE
> Task :pkl-commons-cli:classes
> Task :pkl-commons-cli:jar
> Task :pkl-cli:compileKotlin
> Task :pkl-cli:compileJava NO-SOURCE
> Task :pkl-cli:classes UP-TO-DATE
> Task :pkl-cli:jar
> Task :pkl-cli:shadowJar
> Task :pkl-cli:javaExecutable
> Task :pkl-cli:javadoc SKIPPED
> Task :pkl-cli:javadocJar
> Task :pkl-cli:assemble
> Task :pkl-cli:build

[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 31m 3s
41 actionable tasks: 41 executed
Consider enabling configuration cache to speed up this build: https://docs.gradle.org/9.3.1/userguide/configuration_cache_enabling.html
buildPhase completed in 31 minutes 5 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8
To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 
Type-safe project accessors is an incubating feature.
> Task :buildSrc:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :buildSrc:generateExternalPluginSpecBuilders UP-TO-DATE
> Task :buildSrc:extractPrecompiledScriptPluginPlugins UP-TO-DATE
> Task :buildSrc:compilePluginsBlocks UP-TO-DATE
> Task :buildSrc:generatePrecompiledScriptPluginAccessors UP-TO-DATE
> Task :buildSrc:generateScriptPluginAdapters UP-TO-DATE
> Task :buildSrc:compileKotlin UP-TO-DATE
> Task :buildSrc:compileJava NO-SOURCE
> Task :buildSrc:compileGroovy NO-SOURCE
> Task :buildSrc:pluginDescriptors UP-TO-DATE
> Task :buildSrc:processResources UP-TO-DATE
> Task :buildSrc:classes UP-TO-DATE
> Task :buildSrc:jar UP-TO-DATE
[org.jetbrains.intellij.platform] Configuration 'intellijPlatformDependency' has some resolution errors. LocalIvyArtifactPathComponentMetadataRule will not be registered.

[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

FAILURE: Build failed with an exception.

* What went wrong:
Could not determine the dependencies of task ':pkl-internal-intellij-plugin:test'.
> Could not resolve all files for configuration ':pkl-internal-intellij-plugin:intellijPlatformDependency'.
   > Could not resolve all dependencies for configuration ':pkl-internal-intellij-plugin:intellijPlatformDependency'.
      > Could not find idea:ideaIC:2025.2.3.
        Searched in the following locations:
          - https://repo.maven.apache.org/maven2/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
          - https://download.jetbrains.com/idea/ideaIC-2025.2.3-aarch64.tar.gz
          - https://download.jetbrains.com/idea/ideaIC-2025.2.3.aarch64.tar.gz
          - https://download.jetbrains.com/idea/2025.2.3/ideaIC-2025.2.3-aarch64.tar.gz
          - https://download.jetbrains.com/idea/2025.2.3/ideaIC-2025.2.3.aarch64.tar.gz
          - https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
          - https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/snapshots/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
          - https://cache-redirector.jetbrains.com/intellij-dependencies/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
          - https://cache-redirector.jetbrains.com/plugins.jetbrains.com/maven/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
        Required by:
            project ':pkl-internal-intellij-plugin'

* Try:
> The project declares repositories, effectively ignoring the repositories you have declared in the settings.
   To determine how project repositories are declared, configure your build to fail on project repositories.
   For more information, please refer to https://docs.gradle.org/9.3.1/userguide/declaring_repositories.html#sub:fail_build_on_project_repositories in the Gradle documentation.
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 2m 31s
9 actionable tasks: 9 up-to-date
```
