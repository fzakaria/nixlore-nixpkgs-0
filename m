From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pkl_0.29.1_=E2=86=92_0.30.0?=
Date: Fri, 27 Feb 2026 11:16:50 +0000
Message-ID: <462850.c3972337066@nixpkgs.nixlore.dev>
In-Reply-To: <462850@nixpkgs.nixlore.dev>
References: <462850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462850#issuecomment-3972337066
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it got a lot farther ahead in the build before failing

nix log /nix/store/vql96r8iribr0qvdp43hp9r9z4z10d67-pkl-0.31.0.drv
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sb6qkk703s4jbi2nqh864fqzp1dq534r-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/9gh9va1n6h75kpmrd1jwjrp3awqlfyr2-fix_kotlin_classpath.patch
patching file pkl-gradle/pkl-gradle.gradle.kts
applying patch /nix/store/rfbw6k2kj8csirllflfx4x3dd72lxw1g-disable_gradle_codegen_tests.patch
patching file pkl-gradle/src/test/kotlin/org/pkl/gradle/JavaCodeGeneratorsTest.kt
patching file pkl-gradle/src/test/kotlin/org/pkl/gradle/KotlinCodeGeneratorsTest.kt
applying patch /nix/store/jy8vyjjpcxdcn7r30ix2g3izli487921-disable_bad_tests.patch
patching file pkl-cli/src/test/kotlin/org/pkl/cli/CliEvaluatorTest.kt
Hunk #1 succeeded at 1583 (offset 86 lines).
applying patch /nix/store/1qj7yqf7mkskn6vpwnq68kdnhmsp9pzh-0001-fix-updateDependencyLocks.patch
patching file bench/gradle.lockfile
patching file docs/gradle.lockfile
patching file pkl-bom/gradle.lockfile
patching file pkl-cli/gradle.lockfile
patching file pkl-codegen-java/gradle.lockfile
patching file pkl-codegen-kotlin/gradle.lockfile
patching file pkl-commons-cli/gradle.lockfile
patching file pkl-commons-test/gradle.lockfile
patching file pkl-commons/gradle.lockfile
patching file pkl-config-java/gradle.lockfile
patching file pkl-config-kotlin/gradle.lockfile
patching file pkl-core/gradle.lockfile
patching file pkl-doc/gradle.lockfile
patching file pkl-executor/gradle.lockfile
patching file pkl-formatter/gradle.lockfile
patching file pkl-gradle/gradle.lockfile
patching file pkl-internal-intellij-plugin/gradle.lockfile
patching file pkl-parser/gradle.lockfile
patching file pkl-server/gradle.lockfile
patching file pkl-tools/gradle.lockfile
patching file stdlib/gradle.lockfile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/tmp.9aIZhjTVRh /build/source
/build/source
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8
Owner: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Issuer: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Serial number: 1a220d6172d5f7b957e6a3e11f156365464d0c8d
Valid from: Fri Feb 27 11:12:02 UTC 2026 until: Sat Feb 28 11:12:02 UTC 2026
Certificate fingerprints:
	 SHA1: 54:BB:91:AB:A4:82:2D:82:77:A7:D3:1E:AB:20:E2:42:13:F0:11:5D
	 SHA256: 05:B4:BB:33:04:D4:84:3E:03:4B:46:D2:88:5F:E7:EA:E9:D6:6D:F7:2D:CB:F9:3E:C8:AC:28:2B:29:DA:68:9B
Signature algorithm name: SHA256withRSA
Subject Public Key Algorithm: 2048-bit RSA key
Version: 3

Extensions: 

#1: ObjectId: 2.5.29.35 Criticality=false
AuthorityKeyIdentifier [
KeyIdentifier [
0000: 97 20 52 D6 10 9F AB 5A   20 AD 43 86 B1 C7 BE A8  . R....Z .C.....
0010: F8 3B 13 F5                                        .;..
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
0000: 97 20 52 D6 10 9F AB 5A   20 AD 43 86 B1 C7 BE A8  . R....Z .C.....
0010: F8 3B 13 F5                                        .;..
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
> Task :buildSrc:generateScriptPluginAdapters
> Task :buildSrc:pluginDescriptors
> Task :buildSrc:processResources
> Task :buildSrc:compilePluginsBlocks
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
> Task :pkl-bom:assemble UP-TO-DATE
> Task :assemble UP-TO-DATE
> Task :pkl-formatter:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-executor:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :bench:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-cli:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-commons-cli:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :docs:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-core:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-internal-intellij-plugin:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-gradle:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-doc:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-config-kotlin:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-config-java:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-commons-test:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-codegen-kotlin:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-server:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-codegen-java:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-parser:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-commons:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :pkl-tools:processResources NO-SOURCE
> Task :pkl-config-kotlin:workAroundKotlinGradlePluginBug
> Task :pkl-cli:workAroundKotlinGradlePluginBug
> Task :pkl-formatter:workAroundKotlinGradlePluginBug
> Task :pkl-commons-cli:workAroundKotlinGradlePluginBug
> Task :pkl-gradle:workAroundKotlinGradlePluginBug
> Task :pkl-doc:workAroundKotlinGradlePluginBug
> Task :pkl-config-java:workAroundKotlinGradlePluginBug
> Task :bench:compileKotlin SKIPPED
> Task :pkl-executor:compileKotlin SKIPPED
> Task :pkl-codegen-kotlin:workAroundKotlinGradlePluginBug
> Task :pkl-commons-test:workAroundKotlinGradlePluginBug
> Task :bench:workAroundKotlinGradlePluginBug
> Task :pkl-codegen-java:workAroundKotlinGradlePluginBug
> Task :pkl-parser:compileKotlin SKIPPED
> Task :pkl-codegen-kotlin:processResources NO-SOURCE
> Task :docs:compileKotlin NO-SOURCE
> Task :pkl-server:workAroundKotlinGradlePluginBug
> Task :pkl-config-java:processResources NO-SOURCE
> Task :pkl-tools:javadocPlaceholder NO-SOURCE
> Task :bench:compileJava NO-SOURCE
> Task :pkl-cli:processResources NO-SOURCE
> Task :pkl-gradle:pluginDescriptors
> Task :pkl-config-kotlin:processResources NO-SOURCE
> Task :pkl-formatter:processResources NO-SOURCE
> Task :pkl-parser:workAroundKotlinGradlePluginBug
> Task :pkl-codegen-java:processResources NO-SOURCE
> Task :pkl-executor:workAroundKotlinGradlePluginBug
> Task :bench:processResources NO-SOURCE
> Task :docs:compileJava NO-SOURCE
> Task :pkl-server:processResources NO-SOURCE
> Task :pkl-commons-test:zip-badChecksum@1.0.0
> Task :bench:classes UP-TO-DATE
> Task :docs:processResources NO-SOURCE
> Task :docs:classes UP-TO-DATE
> Task :pkl-gradle:processResources
> Task :pkl-commons-cli:processResources
> Task :docs:jar
> Task :bench:jar
> Task :docs:assemble
> Task :pkl-config-kotlin:sourcesJar
> Task :pkl-codegen-kotlin:sourcesJar
> Task :pkl-codegen-java:sourcesJar
> Task :pkl-server:sourcesJar
> Task :pkl-formatter:sourcesJar
> Task :bench:javadoc NO-SOURCE
> Task :pkl-doc:processResources
> Task :stdlib:stdlibZip
> Task :stdlib:assemble
> Task :bench:javadocJar
> Task :pkl-cli:sourcesJar
> Task :bench:sourcesJar
> Task :bench:assemble
> Task :pkl-gradle:sourcesJar
> Task :pkl-commons-test:copy-badChecksum@1.0.0
> Task :pkl-config-java:sourcesJar
> Task :pkl-commons-test:zip-badImportsWithinPackage@1.0.0
> Task :pkl-commons-test:copy-badImportsWithinPackage@1.0.0
> Task :pkl-commons-cli:sourcesJar
> Task :pkl-commons-test:zip-badMetadataJson@1.0.0
> Task :pkl-commons-test:copy-badMetadataJson@1.0.0
> Task :pkl-commons-test:zip-badPackageZipUrl@1.0.0
> Task :pkl-commons-test:copy-badPackageZipUrl@1.0.0
> Task :pkl-commons-test:zip-birds@0.5.0
> Task :pkl-doc:sourcesJar
> Task :pkl-commons-test:copy-birds@0.5.0
> Task :pkl-commons-test:zip-birds@0.6.0
> Task :pkl-commons-test:copy-birds@0.6.0
> Task :pkl-commons-test:zip-birds@0.7.0
> Task :pkl-commons-test:copy-birds@0.7.0
> Task :pkl-commons-test:zip-deprecated@1.0.0
> Task :pkl-commons-test:copy-deprecated@1.0.0
> Task :pkl-commons-test:zip-fruit@1.0.5
> Task :pkl-commons-test:copy-fruit@1.0.5
> Task :pkl-commons-test:zip-fruit@1.1.0
> Task :pkl-commons-test:copy-fruit@1.1.0
> Task :pkl-commons-test:zip-packageContainingWildcardCharacters@1.0.0
> Task :pkl-commons-test:copy-packageContainingWildcardCharacters@1.0.0
> Task :pkl-commons-test:zip-unlisted@1.0.0
> Task :pkl-commons-test:copy-unlisted@1.0.0
> Task :pkl-commons-test:createTestPackages
> Task :pkl-executor:compileJava
> Task :pkl-executor:processResources NO-SOURCE
> Task :pkl-executor:classes
> Task :pkl-executor:jar
> Task :pkl-parser:compileJava
> Task :pkl-parser:processResources
> Task :pkl-parser:classes
> Task :pkl-parser:jar

> Task :pkl-commons-test:generateKeys
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8
Generating 3,072 bit RSA key pair and self-signed certificate (SHA384withRSA) with a validity of 90 days
	for: CN=localhost

> Task :pkl-commons-test:exportCerts
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8
Certificate stored in file <localhost.pem>

> Task :pkl-commons-test:processResources NO-SOURCE
> Task :pkl-commons-test:sourcesJar

> Task :pkl-executor:javadoc
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8

> Task :pkl-executor:javadocJar
> Task :pkl-executor:sourcesJar
> Task :pkl-executor:assemble

> Task :pkl-parser:javadoc
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8

> Task :pkl-parser:javadocJar
> Task :pkl-parser:sourcesJar
> Task :pkl-parser:assemble
> Task :pkl-commons:workAroundKotlinGradlePluginBug
> Task :pkl-core:compileKotlin SKIPPED
> Task :pkl-commons:processResources NO-SOURCE
> Task :pkl-core:processGeneratorResources
> Task :pkl-core:workAroundKotlinGradlePluginBug
> Task :pkl-commons:sourcesJar
> Task :pkl-core:processResources
> Task :pkl-core:sourcesJar
> Task :pkl-core:compileGeneratorKotlin
> Task :pkl-commons:compileKotlin
> Task :pkl-core:compileGeneratorJava NO-SOURCE
> Task :pkl-commons:compileJava NO-SOURCE
> Task :pkl-core:generatorClasses
> Task :pkl-commons:classes UP-TO-DATE
> Task :pkl-commons:jar
> Task :pkl-commons:javadoc NO-SOURCE
> Task :pkl-commons:javadocJar
> Task :pkl-commons:assemble
> Task :pkl-formatter:compileKotlin
> Task :pkl-formatter:compileJava NO-SOURCE
> Task :pkl-formatter:classes UP-TO-DATE
> Task :pkl-formatter:jar
> Task :pkl-formatter:javadoc NO-SOURCE
> Task :pkl-formatter:javadocJar
> Task :pkl-formatter:assemble
> Task :pkl-commons-test:compileKotlin
> Task :pkl-commons-test:compileJava NO-SOURCE
> Task :pkl-commons-test:classes UP-TO-DATE
> Task :pkl-commons-test:jar
> Task :pkl-commons-test:javadoc NO-SOURCE
> Task :pkl-commons-test:javadocJar
> Task :pkl-commons-test:assemble

> Task :pkl-core:compileJava
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :pkl-core:classes
> Task :pkl-config-java:compileKotlin SKIPPED
> Task :pkl-core:jar

> Task :pkl-config-java:compileJava
warning: unknown enum constant When.MAYBE
  reason: class file for javax.annotation.meta.When not found
1 warning

> Task :pkl-config-java:classes
> Task :pkl-config-java:jar
> Task :pkl-config-kotlin:compileKotlin
> Task :pkl-config-kotlin:compileJava NO-SOURCE
> Task :pkl-config-kotlin:classes UP-TO-DATE
> Task :pkl-config-kotlin:jar
> Task :pkl-config-kotlin:javadoc NO-SOURCE
> Task :pkl-config-kotlin:javadocJar
> Task :pkl-config-kotlin:assemble

> Task :pkl-core:javadoc
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8

> Task :pkl-internal-intellij-plugin:initializeIntellijPlatformPlugin
[org.jetbrains.intellij.platform] Failed to query the value of task ':pkl-internal-intellij-plugin:initializeIntellijPlatformPlugin' property 'latestPluginVersion'.
org.gradle.api.internal.provider.AbstractProperty$PropertyQueryException: Failed to query the value of task ':pkl-internal-intellij-plugin:initializeIntellijPlatformPlugin' property 'latestPluginVersion'.
	at org.gradle.api.internal.provider.AbstractProperty.doCalculateValue(AbstractProperty.java:179)
	at org.gradle.api.internal.provider.AbstractProperty.calculateOwnValue(AbstractProperty.java:169)
	at org.gradle.api.internal.provider.AbstractMinimalProvider.calculateOwnPresentValue(AbstractMinimalProvider.java:80)
	at org.gradle.api.internal.provider.AbstractMinimalProvider.get(AbstractMinimalProvider.java:100)
	at org.jetbrains.intellij.platform.gradle.tasks.InitializeIntelliJPlatformPluginTask.checkPluginVersion(InitializeIntelliJPlatformPluginTask.kt:103)
	at org.jetbrains.intellij.platform.gradle.tasks.InitializeIntelliJPlatformPluginTask.initialize(InitializeIntelliJPlatformPluginTask.kt:82)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at org.gradle.internal.reflect.JavaMethod.invoke(JavaMethod.java:125)
	at org.gradle.api.internal.project.taskfactory.StandardTaskAction.doExecute(StandardTaskAction.java:58)
	at org.gradle.api.internal.project.taskfactory.StandardTaskAction.execute(StandardTaskAction.java:51)
	at org.gradle.api.internal.project.taskfactory.StandardTaskAction.execute(StandardTaskAction.java:29)
	at org.gradle.api.internal.tasks.execution.TaskExecution$3.run(TaskExecution.java:259)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$1.execute(DefaultBuildOperationRunner.java:29)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$1.execute(DefaultBuildOperationRunner.java:26)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$2.execute(DefaultBuildOperationRunner.java:66)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$2.execute(DefaultBuildOperationRunner.java:59)
	at org.gradle.internal.operations.DefaultBuildOperationRunner.execute(DefaultBuildOperationRunner.java:166)
	at org.gradle.internal.operations.DefaultBuildOperationRunner.execute(DefaultBuildOperationRunner.java:59)
	at org.gradle.internal.operations.DefaultBuildOperationRunner.run(DefaultBuildOperationRunner.java:47)
	at org.gradle.api.internal.tasks.execution.TaskExecution.executeAction(TaskExecution.java:244)
	at org.gradle.api.internal.tasks.execution.TaskExecution.executeActions(TaskExecution.java:227)
	at org.gradle.api.internal.tasks.execution.TaskExecution.executeWithPreviousOutputFiles(TaskExecution.java:210)
	at org.gradle.api.internal.tasks.execution.TaskExecution.execute(TaskExecution.java:176)
	at org.gradle.internal.execution.steps.ExecuteStep.executeInternal(ExecuteStep.java:110)
	at org.gradle.internal.execution.steps.ExecuteStep.access$000(ExecuteStep.java:47)
	at org.gradle.internal.execution.steps.ExecuteStep$1.call(ExecuteStep.java:64)
	at org.gradle.internal.execution.steps.ExecuteStep$1.call(ExecuteStep.java:61)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$CallableBuildOperationWorker.execute(DefaultBuildOperationRunner.java:209)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$CallableBuildOperationWorker.execute(DefaultBuildOperationRunner.java:204)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$2.execute(DefaultBuildOperationRunner.java:66)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$2.execute(DefaultBuildOperationRunner.java:59)
	at org.gradle.internal.operations.DefaultBuildOperationRunner.execute(DefaultBuildOperationRunner.java:166)
	at org.gradle.internal.operations.DefaultBuildOperationRunner.execute(DefaultBuildOperationRunner.java:59)
	at org.gradle.internal.operations.DefaultBuildOperationRunner.call(DefaultBuildOperationRunner.java:53)
	at org.gradle.internal.execution.steps.ExecuteStep.execute(ExecuteStep.java:61)
	at org.gradle.internal.execution.steps.ExecuteStep.execute(ExecuteStep.java:47)
	at org.gradle.internal.execution.steps.CancelExecutionStep.execute(CancelExecutionStep.java:42)
	at org.gradle.internal.execution.steps.TimeoutStep.executeWithoutTimeout(TimeoutStep.java:75)
	at org.gradle.internal.execution.steps.TimeoutStep.execute(TimeoutStep.java:55)
	at org.gradle.internal.execution.steps.PreCreateOutputParentsStep.execute(PreCreateOutputParentsStep.java:51)
	at org.gradle.internal.execution.steps.PreCreateOutputParentsStep.execute(PreCreateOutputParentsStep.java:29)
	at org.gradle.internal.execution.steps.RemovePreviousOutputsStep.executeMutable(RemovePreviousOutputsStep.java:70)
	at org.gradle.internal.execution.steps.RemovePreviousOutputsStep.executeMutable(RemovePreviousOutputsStep.java:40)
	at org.gradle.internal.execution.steps.MutableStep.execute(MutableStep.java:25)
	at org.gradle.internal.execution.steps.BroadcastChangingOutputsStep.execute(BroadcastChangingOutputsStep.java:62)
	at org.gradle.internal.execution.steps.BroadcastChangingOutputsStep.execute(BroadcastChangingOutputsStep.java:27)
	at org.gradle.internal.execution.steps.CaptureOutputsAfterExecutionStep.execute(CaptureOutputsAfterExecutionStep.java:69)
	at org.gradle.internal.execution.steps.CaptureOutputsAfterExecutionStep.execute(CaptureOutputsAfterExecutionStep.java:46)
	at org.gradle.internal.execution.steps.ResolveInputChangesStep.executeMutable(ResolveInputChangesStep.java:39)
	at org.gradle.internal.execution.steps.ResolveInputChangesStep.executeMutable(ResolveInputChangesStep.java:28)
	at org.gradle.internal.execution.steps.MutableStep.execute(MutableStep.java:25)
	at org.gradle.internal.execution.steps.BuildCacheStep.executeWithoutCache(BuildCacheStep.java:192)
	at org.gradle.internal.execution.steps.BuildCacheStep.lambda$execute$1(BuildCacheStep.java:76)
	at org.gradle.internal.Either$Right.fold(Either.java:176)
	at org.gradle.internal.execution.caching.CachingState.fold(CachingState.java:62)
	at org.gradle.internal.execution.steps.BuildCacheStep.execute(BuildCacheStep.java:74)
	at org.gradle.internal.execution.steps.BuildCacheStep.execute(BuildCacheStep.java:49)
	at org.gradle.internal.execution.steps.StoreExecutionStateStep.execute(StoreExecutionStateStep.java:46)
	at org.gradle.internal.execution.steps.StoreExecutionStateStep.execute(StoreExecutionStateStep.java:35)
	at org.gradle.internal.execution.steps.SkipUpToDateStep.executeBecause(SkipUpToDateStep.java:75)
	at org.gradle.internal.execution.steps.SkipUpToDateStep.lambda$execute$2(SkipUpToDateStep.java:53)
	at java.base/java.util.Optional.orElseGet(Optional.java:364)
	at org.gradle.internal.execution.steps.SkipUpToDateStep.execute(SkipUpToDateStep.java:53)
	at org.gradle.internal.execution.steps.SkipUpToDateStep.execute(SkipUpToDateStep.java:35)
	at org.gradle.internal.execution.steps.legacy.MarkSnapshottingInputsFinishedStep.execute(MarkSnapshottingInputsFinishedStep.java:37)
	at org.gradle.internal.execution.steps.legacy.MarkSnapshottingInputsFinishedStep.execute(MarkSnapshottingInputsFinishedStep.java:27)
	at org.gradle.internal.execution.steps.ResolveIncrementalCachingStateStep.executeDelegate(ResolveIncrementalCachingStateStep.java:49)
	at org.gradle.internal.execution.steps.ResolveIncrementalCachingStateStep.executeDelegate(ResolveIncrementalCachingStateStep.java:27)
	at org.gradle.internal.execution.steps.AbstractResolveCachingStateStep.execute(AbstractResolveCachingStateStep.java:71)
	at org.gradle.internal.execution.steps.AbstractResolveCachingStateStep.execute(AbstractResolveCachingStateStep.java:39)
	at org.gradle.internal.execution.steps.ResolveChangesStep.executeMutable(ResolveChangesStep.java:63)
	at org.gradle.internal.execution.steps.ResolveChangesStep.executeMutable(ResolveChangesStep.java:34)
	at org.gradle.internal.execution.steps.MutableStep.execute(MutableStep.java:25)
	at org.gradle.internal.execution.steps.ValidateStep.execute(ValidateStep.java:64)
	at org.gradle.internal.execution.steps.ValidateStep.execute(ValidateStep.java:42)
	at org.gradle.internal.execution.steps.AbstractCaptureStateBeforeExecutionStep.execute(AbstractCaptureStateBeforeExecutionStep.java:77)
	at org.gradle.internal.execution.steps.AbstractCaptureStateBeforeExecutionStep.execute(AbstractCaptureStateBeforeExecutionStep.java:46)
	at org.gradle.internal.execution.steps.AbstractSkipEmptyWorkStep.executeWithNonEmptySources(AbstractSkipEmptyWorkStep.java:133)
	at org.gradle.internal.execution.steps.AbstractSkipEmptyWorkStep.execute(AbstractSkipEmptyWorkStep.java:59)
	at org.gradle.internal.execution.steps.AbstractSkipEmptyWorkStep.execute(AbstractSkipEmptyWorkStep.java:36)
	at org.gradle.internal.execution.steps.legacy.MarkSnapshottingInputsStartedStep.execute(MarkSnapshottingInputsStartedStep.java:38)
	at org.gradle.internal.execution.steps.LoadPreviousExecutionStateStep.execute(LoadPreviousExecutionStateStep.java:36)
	at org.gradle.internal.execution.steps.LoadPreviousExecutionStateStep.execute(LoadPreviousExecutionStateStep.java:23)
	at org.gradle.internal.execution.steps.HandleStaleOutputsStep.executeMutable(HandleStaleOutputsStep.java:77)
	at org.gradle.internal.execution.steps.HandleStaleOutputsStep.executeMutable(HandleStaleOutputsStep.java:43)
	at org.gradle.internal.execution.steps.MutableStep.execute(MutableStep.java:25)
	at org.gradle.internal.execution.steps.AssignMutableWorkspaceStep.lambda$execute$0(AssignMutableWorkspaceStep.java:35)
	at org.gradle.api.internal.tasks.execution.TaskExecution$4.withWorkspace(TaskExecution.java:305)
	at org.gradle.internal.execution.steps.AssignMutableWorkspaceStep.execute(AssignMutableWorkspaceStep.java:31)
	at org.gradle.internal.execution.steps.AssignMutableWorkspaceStep.execute(AssignMutableWorkspaceStep.java:22)
	at org.gradle.internal.execution.steps.ChoosePipelineStep.execute(ChoosePipelineStep.java:40)
	at org.gradle.internal.execution.steps.ChoosePipelineStep.execute(ChoosePipelineStep.java:23)
	at org.gradle.internal.execution.steps.ExecuteWorkBuildOperationFiringStep.lambda$execute$2(ExecuteWorkBuildOperationFiringStep.java:67)
	at java.base/java.util.Optional.orElseGet(Optional.java:364)
	at org.gradle.internal.execution.steps.ExecuteWorkBuildOperationFiringStep.execute(ExecuteWorkBuildOperationFiringStep.java:67)
	at org.gradle.internal.execution.steps.ExecuteWorkBuildOperationFiringStep.execute(ExecuteWorkBuildOperationFiringStep.java:39)
	at org.gradle.internal.execution.steps.IdentityCacheStep.execute(IdentityCacheStep.java:46)
	at org.gradle.internal.execution.steps.IdentityCacheStep.execute(IdentityCacheStep.java:34)
	at org.gradle.internal.execution.steps.IdentifyStep.execute(IdentifyStep.java:44)
	at org.gradle.internal.execution.steps.IdentifyStep.execute(IdentifyStep.java:31)
	at org.gradle.internal.execution.impl.DefaultExecutionEngine$1.execute(DefaultExecutionEngine.java:68)
	at org.gradle.api.internal.tasks.execution.ExecuteActionsTaskExecuter.executeIfValid(ExecuteActionsTaskExecuter.java:132)
	at org.gradle.api.internal.tasks.execution.ExecuteActionsTaskExecuter.execute(ExecuteActionsTaskExecuter.java:121)
	at org.gradle.api.internal.tasks.execution.ProblemsTaskPathTrackingTaskExecuter.execute(ProblemsTaskPathTrackingTaskExecuter.java:41)
	at org.gradle.api.internal.tasks.execution.FinalizePropertiesTaskExecuter.execute(FinalizePropertiesTaskExecuter.java:46)
	at org.gradle.api.internal.tasks.execution.ResolveTaskExecutionModeExecuter.execute(ResolveTaskExecutionModeExecuter.java:51)
	at org.gradle.api.internal.tasks.execution.SkipTaskWithNoActionsExecuter.execute(SkipTaskWithNoActionsExecuter.java:57)
	at org.gradle.api.internal.tasks.execution.SkipOnlyIfTaskExecuter.execute(SkipOnlyIfTaskExecuter.java:74)
	at org.gradle.api.internal.tasks.execution.CatchExceptionTaskExecuter.execute(CatchExceptionTaskExecuter.java:36)
	at org.gradle.api.internal.tasks.execution.EventFiringTaskExecuter$1.executeTask(EventFiringTaskExecuter.java:77)
	at org.gradle.api.internal.tasks.execution.EventFiringTaskExecuter$1.call(EventFiringTaskExecuter.java:55)
	at org.gradle.api.internal.tasks.execution.EventFiringTaskExecuter$1.call(EventFiringTaskExecuter.java:52)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$CallableBuildOperationWorker.execute(DefaultBuildOperationRunner.java:209)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$CallableBuildOperationWorker.execute(DefaultBuildOperationRunner.java:204)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$2.execute(DefaultBuildOperationRunner.java:66)
	at org.gradle.internal.operations.DefaultBuildOperationRunner$2.execute(DefaultBuildOperationRunner.java:59)
	at org.gradle.internal.operations.DefaultBuildOperationRunner.execute(DefaultBuildOperationRunner.java:166)
	at org.gradle.internal.operations.DefaultBuildOperationRunner.execute(DefaultBuildOperationRunner.java:59)
	at org.gradle.internal.operations.DefaultBuildOperationRunner.call(DefaultBuildOperationRunner.java:53)
	at org.gradle.api.internal.tasks.execution.EventFiringTaskExecuter.execute(EventFiringTaskExecuter.java:52)
	at org.gradle.execution.plan.DefaultNodeExecutor.executeLocalTaskNode(DefaultNodeExecutor.java:55)
	at org.gradle.execution.plan.DefaultNodeExecutor.execute(DefaultNodeExecutor.java:34)
	at org.gradle.execution.taskgraph.DefaultTaskExecutionGraph$InvokeNodeExecutorsAction.execute(DefaultTaskExecutionGraph.java:355)
	at org.gradle.execution.taskgraph.DefaultTaskExecutionGraph$InvokeNodeExecutorsAction.execute(DefaultTaskExecutionGraph.java:343)
	at org.gradle.execution.taskgraph.DefaultTaskExecutionGraph$BuildOperationAwareExecutionAction.lambda$execute$0(DefaultTaskExecutionGraph.java:339)
	at org.gradle.internal.operations.CurrentBuildOperationRef.with(CurrentBuildOperationRef.java:84)
	at org.gradle.execution.taskgraph.DefaultTaskExecutionGraph$BuildOperationAwareExecutionAction.execute(DefaultTaskExecutionGraph.java:339)
	at org.gradle.execution.taskgraph.DefaultTaskExecutionGraph$BuildOperationAwareExecutionAction.execute(DefaultTaskExecutionGraph.java:328)
	at org.gradle.execution.plan.DefaultPlanExecutor$ExecutorWorker.execute(DefaultPlanExecutor.java:459)
	at org.gradle.execution.plan.DefaultPlanExecutor$ExecutorWorker.run(DefaultPlanExecutor.java:376)
	at org.gradle.internal.concurrent.ExecutorPolicy$CatchAndRecordFailures.onExecute(ExecutorPolicy.java:64)
	at org.gradle.internal.concurrent.AbstractManagedExecutor$1.run(AbstractManagedExecutor.java:47)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
	at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.io.UncheckedIOException: java.io.FileNotFoundException: https://plugins.gradle.org/m2/org/jetbrains/intellij/platform/intellij-platform-gradle-plugin/maven-metadata.xml
	at org.gradle.internal.UncheckedException.throwAsUncheckedException(UncheckedException.java:63)
	at org.gradle.internal.UncheckedException.throwAsUncheckedException(UncheckedException.java:42)
	at org.gradle.internal.Try$Failure.get(Try.java:244)
	at org.gradle.api.internal.provider.DefaultValueSourceProviderFactory$ObtainedValueHolder.asNullableValue(DefaultValueSourceProviderFactory.java:375)
	at org.gradle.api.internal.provider.DefaultValueSourceProviderFactory$ValueSourceProvider.calculateOwnValue(DefaultValueSourceProviderFactory.java:273)
	at org.gradle.api.internal.provider.AbstractMinimalProvider.calculateValue(AbstractMinimalProvider.java:115)
	at org.gradle.api.internal.provider.TransformBackedProvider.calculateOwnValue(TransformBackedProvider.java:81)
	at org.gradle.api.internal.provider.AbstractMinimalProvider.calculateValue(AbstractMinimalProvider.java:115)
	at org.gradle.api.internal.provider.DefaultProperty.calculateValueFrom(DefaultProperty.java:157)
	at org.gradle.api.internal.provider.DefaultProperty.calculateValueFrom(DefaultProperty.java:33)
	at org.gradle.api.internal.provider.AbstractProperty.doCalculateValue(AbstractProperty.java:176)
	... 135 more
Caused by: java.io.FileNotFoundException: https://plugins.gradle.org/m2/org/jetbrains/intellij/platform/intellij-platform-gradle-plugin/maven-metadata.xml
	at java.base/sun.net.www.protocol.http.HttpURLConnection.getInputStream0(HttpURLConnection.java:2010)
	at java.base/sun.net.www.protocol.http.HttpURLConnection.getInputStream(HttpURLConnection.java:1615)
	at java.base/sun.net.www.protocol.https.HttpsURLConnectionImpl.getInputStream(HttpsURLConnectionImpl.java:223)
	at java.base/java.net.URL.openStream(URL.java:1325)
	at org.jetbrains.intellij.platform.gradle.models.CoordinatesKt.resolveLatestVersion(Coordinates.kt:55)
	at org.jetbrains.intellij.platform.gradle.providers.LatestPluginVersionValueSource.obtain(LatestPluginVersionValueSource.kt:19)
	at org.jetbrains.intellij.platform.gradle.providers.LatestPluginVersionValueSource.obtain(LatestPluginVersionValueSource.kt:14)
	at org.gradle.api.internal.provider.DefaultValueSourceProviderFactory$LazilyObtainedValue.lambda$new$0(DefaultValueSourceProviderFactory.java:306)
	at org.gradle.internal.model.CalculatedValueContainerFactory$SupplierBackedCalculator.calculateValue(CalculatedValueContainerFactory.java:69)
	at org.gradle.internal.model.CalculatedValueContainer$CalculationState.lambda$attachValue$0(CalculatedValueContainer.java:227)
	at org.gradle.internal.Try.ofFailable(Try.java:46)
	at org.gradle.internal.model.CalculatedValueContainer$CalculationState.attachValue(CalculatedValueContainer.java:222)
	at org.gradle.internal.model.CalculatedValueContainer.finalizeIfNotAlready(CalculatedValueContainer.java:195)
	at org.gradle.internal.model.CalculatedValueContainer.finalizeIfNotAlready(CalculatedValueContainer.java:186)
	at org.gradle.api.internal.provider.DefaultValueSourceProviderFactory$LazilyObtainedValue.obtain(DefaultValueSourceProviderFactory.java:321)
	... 142 more

> Task :pkl-internal-intellij-plugin:patchPluginXml
> Task :pkl-internal-intellij-plugin:processResources
> Task :pkl-server:compileKotlin
> Task :pkl-server:compileJava NO-SOURCE
> Task :pkl-server:classes UP-TO-DATE
> Task :pkl-server:jar
> Task :pkl-server:javadoc NO-SOURCE
> Task :pkl-internal-intellij-plugin:generateManifest
> Task :pkl-server:javadocJar
> Task :pkl-server:assemble

> Task :pkl-config-java:javadoc
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8
warning: unknown enum constant When.MAYBE
  reason: class file for javax.annotation.meta.When not found
1 warning

> Task :pkl-config-java:javadocJar
> Task :pkl-commons-cli:compileKotlin
> Task :pkl-commons-cli:compileJava NO-SOURCE
> Task :pkl-commons-cli:classes
> Task :pkl-commons-cli:jar
> Task :pkl-commons-cli:javadoc NO-SOURCE
> Task :pkl-commons-cli:javadocJar
> Task :pkl-commons-cli:assemble
> Task :pkl-codegen-java:compileKotlin
> Task :pkl-codegen-java:compileJava NO-SOURCE
> Task :pkl-codegen-java:classes UP-TO-DATE
> Task :pkl-codegen-kotlin:compileKotlin
> Task :pkl-codegen-kotlin:compileJava NO-SOURCE
> Task :pkl-codegen-kotlin:classes UP-TO-DATE
> Task :pkl-codegen-java:jar
> Task :pkl-codegen-kotlin:jar
> Task :pkl-internal-intellij-plugin:compileKotlin
> Task :pkl-internal-intellij-plugin:compileJava NO-SOURCE
> Task :pkl-internal-intellij-plugin:classes
> Task :pkl-internal-intellij-plugin:instrumentCode
> Task :pkl-internal-intellij-plugin:jar
> Task :pkl-internal-intellij-plugin:instrumentedJar
> Task :pkl-internal-intellij-plugin:composedJar
> Task :pkl-internal-intellij-plugin:prepareSandbox
> Task :pkl-internal-intellij-plugin:buildSearchableOptions FAILED
> Task :pkl-cli:compileKotlin

> Task :pkl-core:javadoc
/build/source/pkl-core/src/main/java/org/pkl/core/util/paguro/RrbTree.java:1019: warning: invalid input: '<'
     * @param size the number of items to insert. Must be size < MAX_NODE_LENGTH
                                                               ^
/build/source/pkl-core/src/main/java/org/pkl/core/util/paguro/package-info.java:11: warning: invalid input: '&'
 * <p>Copyright 2016-05-28 PlanBase Inc. & Glen Peterson
                                         ^

> Task :pkl-codegen-java:shadowJar
> Task :pkl-codegen-kotlin:shadowJar
> Task :pkl-config-java:shadowJar

> Task :pkl-doc:compileKotlin
w: file:///build/source/pkl-doc/src/main/kotlin/org/pkl/doc/PageGenerator.kt:38:24 Redundant creation of Json default format. Creating instances for each usage can be slow.

> Task :pkl-core:javadoc
2 warnings

[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':pkl-internal-intellij-plugin:buildSearchableOptions'.
> Error while evaluating property 'javaLauncher' of task ':pkl-internal-intellij-plugin:buildSearchableOptions'.
   > Failed to calculate the value of task ':pkl-internal-intellij-plugin:buildSearchableOptions' property 'javaLauncher'.
      > Failed to query the value of task ':pkl-internal-intellij-plugin:buildSearchableOptions' property 'runtimeMetadata'.
         > A problem occurred starting process 'command '/build/tmp.eUibSVK6SY/caches/9.3.1/transforms/10c1fd0bd18266987c7d251b6ec8ce52/transformed/ideaIC-2025.2.3/jbr/bin/java''

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 2m 14s
132 actionable tasks: 132 executed
```
