From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: 8.1.2 -> 8.2.2
Date: Sun, 11 Jan 2026 14:48:17 +0000
Message-ID: <478821.c3734670155@nixpkgs.nixlore.dev>
In-Reply-To: <478821@nixpkgs.nixlore.dev>
References: <478821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478821#issuecomment-3734670155
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #478821
- Attribute: `nzbhydra2`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --expr 'with import /tmp/nix-shell.AVK12m/.tmp2a515a/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; nzbhydra2.src' (+ --check if cached)`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/yl07kzyhpwjyzi4rviz87f8gnf7ma6km-source.drv
building '/nix/store/yl07kzyhpwjyzi4rviz87f8gnf7ma6km-source.drv'...
structuredAttrs is enabled

trying https://github.com/theotherp/nzbhydra2/archive/refs/tags/v8.2.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 10063k   0 10063k   0     0  6682k     0  --:--:--  0:00:01 --:--:-- 11063k
unpacking source archive /build/download.tar.gz
/nix/store/cqplp3x8dfqqrbi21xwhxjnb8isswjy5-source

```
### Step 2: Build `.fetchedMavenDeps`

- **Command**: `nix-build --no-out-link --expr 'with import /tmp/nix-shell.AVK12m/.tmp2a515a/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; nzbhydra2.fetchedMavenDeps' (+ --check if cached)`
- **Status**: Exit Code: 0

fetchedMavenDeps Build Logs (Last 100 lines)
```
...
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-parent/25/commons-parent-25.pom (48 kB at 1.2 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/3.1.1/plexus-archiver-3.1.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/3.1.1/plexus-archiver-3.1.1.pom (5.0 kB at 102 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus/3.2/plexus-3.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus/3.2/plexus-3.2.pom (19 kB at 536 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/3.0.22/plexus-utils-3.0.22.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/3.0.22/plexus-utils-3.0.22.pom (3.8 kB at 98 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/2.7.1/plexus-io-2.7.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/2.7.1/plexus-io-2.7.1.pom (4.9 kB at 129 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.10/commons-compress-1.10.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.10/commons-compress-1.10.pom (13 kB at 306 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-parent/38/commons-parent-38.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-parent/38/commons-parent-38.pom (62 kB at 1.4 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-archiver/3.0.2/maven-archiver-3.0.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/maven-shared-utils/3.0.0/maven-shared-utils-3.0.0.jar
Downloading from central: https://repo.maven.apache.org/maven2/commons-io/commons-io/2.4/commons-io-2.4.jar
Downloading from central: https://repo.maven.apache.org/maven2/com/google/code/findbugs/jsr305/2.0.1/jsr305-2.0.1.jar
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/3.1.1/plexus-archiver-3.1.1.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-archiver/3.0.2/maven-archiver-3.0.2.jar (23 kB at 598 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/2.7.1/plexus-io-2.7.1.jar
Downloaded from central: https://repo.maven.apache.org/maven2/com/google/code/findbugs/jsr305/2.0.1/jsr305-2.0.1.jar (32 kB at 449 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.10/commons-compress-1.10.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-io/2.7.1/plexus-io-2.7.1.jar (86 kB at 1.1 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/3.0.22/plexus-utils-3.0.22.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/shared/maven-shared-utils/3.0.0/maven-shared-utils-3.0.0.jar (155 kB at 2.0 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/commons-io/commons-io/2.4/commons-io-2.4.jar (185 kB at 2.3 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/3.1.1/plexus-archiver-3.1.1.jar (178 kB at 1.7 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.10/commons-compress-1.10.jar (409 kB at 3.5 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/3.0.22/plexus-utils-3.0.22.jar (245 kB at 1.7 MB/s)
[INFO] Building jar: /build/source/core/target/core-8.2.1.jar
[INFO] 
[INFO] --- spring-boot:3.1.5:repackage (default) @ core ---
Downloading from central: https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-buildpack-platform/3.1.5/spring-boot-buildpack-platform-3.1.5.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-buildpack-platform/3.1.5/spring-boot-buildpack-platform-3.1.5.pom (3.2 kB at 70 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.14.2/jackson-databind-2.14.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.14.2/jackson-databind-2.14.2.pom (19 kB at 487 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/jackson-base/2.14.2/jackson-base-2.14.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/jackson-base/2.14.2/jackson-base-2.14.2.pom (10 kB at 249 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/jackson-bom/2.14.2/jackson-bom-2.14.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/jackson-bom/2.14.2/jackson-bom-2.14.2.pom (17 kB at 407 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-annotations/2.14.2/jackson-annotations-2.14.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-annotations/2.14.2/jackson-annotations-2.14.2.pom (6.2 kB at 141 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-core/2.14.2/jackson-core-2.14.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-core/2.14.2/jackson-core-2.14.2.pom (7.0 kB at 159 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/module/jackson-module-parameter-names/2.14.2/jackson-module-parameter-names-2.14.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/module/jackson-module-parameter-names/2.14.2/jackson-module-parameter-names-2.14.2.pom (4.4 kB at 91 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/module/jackson-modules-java8/2.14.2/jackson-modules-java8-2.14.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/module/jackson-modules-java8/2.14.2/jackson-modules-java8-2.14.2.pom (3.1 kB at 70 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/client5/httpclient5/5.2.1/httpclient5-5.2.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/client5/httpclient5/5.2.1/httpclient5-5.2.1.pom (6.0 kB at 130 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/client5/httpclient5-parent/5.2.1/httpclient5-parent-5.2.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/client5/httpclient5-parent/5.2.1/httpclient5-parent-5.2.1.pom (17 kB at 412 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/httpcomponents-parent/13/httpcomponents-parent-13.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/httpcomponents-parent/13/httpcomponents-parent-13.pom (30 kB at 687 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5/5.2/httpcore5-5.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5/5.2/httpcore5-5.2.pom (3.9 kB at 86 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5-parent/5.2/httpcore5-parent-5.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5-parent/5.2/httpcore5-parent-5.2.pom (14 kB at 319 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5-h2/5.2/httpcore5-h2-5.2.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5-h2/5.2/httpcore5-h2-5.2.pom (3.6 kB at 90 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-loader-tools/3.1.5/spring-boot-loader-tools-3.1.5.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-loader-tools/3.1.5/spring-boot-loader-tools-3.1.5.pom (2.2 kB at 52 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-buildpack-platform/3.1.5/spring-boot-buildpack-platform-3.1.5.jar
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.14.2/jackson-databind-2.14.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-annotations/2.14.2/jackson-annotations-2.14.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-core/2.14.2/jackson-core-2.14.2.jar
Downloading from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/module/jackson-module-parameter-names/2.14.2/jackson-module-parameter-names-2.14.2.jar
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/module/jackson-module-parameter-names/2.14.2/jackson-module-parameter-names-2.14.2.jar (9.5 kB at 182 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/client5/httpclient5/5.2.1/httpclient5-5.2.1.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-buildpack-platform/3.1.5/spring-boot-buildpack-platform-3.1.5.jar (262 kB at 4.5 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5/5.2/httpcore5-5.2.jar
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.14.2/jackson-databind-2.14.2.jar (1.6 MB at 23 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5-h2/5.2/httpcore5-h2-5.2.jar
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-annotations/2.14.2/jackson-annotations-2.14.2.jar (77 kB at 1.1 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-loader-tools/3.1.5/spring-boot-loader-tools-3.1.5.jar
Downloaded from central: https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-core/2.14.2/jackson-core-2.14.2.jar (459 kB at 6.0 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5-h2/5.2/httpcore5-h2-5.2.jar (237 kB at 2.0 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/client5/httpclient5/5.2.1/httpclient5-5.2.1.jar (840 kB at 6.3 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-loader-tools/3.1.5/spring-boot-loader-tools-3.1.5.jar (251 kB at 1.7 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/httpcomponents/core5/httpcore5/5.2/httpcore5-5.2.jar (853 kB at 5.2 MB/s)
[INFO] Attaching repackaged archive /build/source/core/target/core-8.2.1-exec.jar with classifier exec
[INFO] ------------------------------------------------------------------------
[INFO] Reactor Summary:
[INFO] 
[INFO] other 3.0.0 ........................................ SUCCESS [  0.001 s]
[INFO] nzbhydra2 8.2.1 .................................... SUCCESS [  0.000 s]
[INFO] shared 8.2.1 ....................................... SUCCESS [  0.000 s]
[INFO] mapping 8.2.1 ...................................... SUCCESS [  7.692 s]
[INFO] mockserver 3.1.0 ................................... SUCCESS [ 11.789 s]
[INFO] sockslib 3.0.0 ..................................... SUCCESS [  2.640 s]
[INFO] core 8.2.1 ......................................... SUCCESS [01:00 min]
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  01:22 min
[INFO] Finished at: 2026-01-11T14:47:34Z
[INFO] ------------------------------------------------------------------------
buildPhase completed in 1 minutes 50 seconds
Running phase: installPhase
/nix/store/ma5k4agv0036hl034l4b5n05p58a73wr-maven-deps-nzbhydra2-8.2.1
```
### Step 3: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /tmp/nix-shell.AVK12m/.tmp2a515a/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).nzbhydra2' (+ --rebuild if cached)`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
nzbhydra2>      at org.mockito.internal.util.reflection.ModuleMemberAccessor.invoke(ModuleMemberAccessor.java:55)
nzbhydra2>      at org.mockito.internal.creation.bytebuddy.MockMethodAdvice.tryInvoke(MockMethodAdvice.java:314)
nzbhydra2> 
nzbhydra2> -2026-01-11 14:48:11.798 ERROR --- [           main] n.w.HydraOkHttp3ClientHttpRequestFactory : [ID: 30916] Error analyzing host www.google.de
nzbhydra2> 
nzbhydra2> java.net.UnknownHostException: www.google.de
nzbhydra2>      at java.base/java.net.InetAddress$CachedLookup.get(InetAddress.java:988)
nzbhydra2>      at java.base/java.net.InetAddress.getAllByName0(InetAddress.java:1818)
nzbhydra2>      at java.base/java.net.InetAddress.getAllByName(InetAddress.java:1688)
nzbhydra2>      at java.base/java.net.InetAddress.getByName(InetAddress.java:1568)
nzbhydra2>      at org.nzbhydra.webaccess.HydraOkHttp3ClientHttpRequestFactory.isHostInLocalNetwork(HydraOkHttp3ClientHttpRequestFactory.java:260)
nzbhydra2>      at org.nzbhydra.webaccess.HydraOkHttp3ClientHttpRequestFactory.isUriToBeIgnoredByProxy(HydraOkHttp3ClientHttpRequestFactory.java:228)
nzbhydra2>      at java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:733)
nzbhydra2>      at org.mockito.internal.util.reflection.InstrumentationMemberAccessor$Dispatcher$ByteBuddy$dPcdbt5L.invokeWithArguments(Unknown Source)
nzbhydra2>      at org.mockito.internal.util.reflection.InstrumentationMemberAccessor.invoke(InstrumentationMemberAccessor.java:251)
nzbhydra2>      at org.mockito.internal.util.reflection.ModuleMemberAccessor.invoke(ModuleMemberAccessor.java:55)
nzbhydra2>      at org.mockito.internal.creation.bytebuddy.MockMethodAdvice.tryInvoke(MockMethodAdvice.java:314)
nzbhydra2>      at org.mockito.internal.creation.bytebuddy.MockMethodAdvice$RealMethodCall.invoke(MockMethodAdvice.java:234)
nzbhydra2>      at org.mockito.internal.invocation.InterceptedInvocation.callRealMethod(InterceptedInvocation.java:142)
nzbhydra2>      at org.mockito.internal.stubbing.answers.CallsRealMethods.answer(CallsRealMethods.java:45)
nzbhydra2>      at org.mockito.Answers.answer(Answers.java:90)
nzbhydra2> 
nzbhydra2> -2026-01-11 14:48:11.800 ERROR --- [           main] n.w.HydraOkHttp3ClientHttpRequestFactory : [ID: 30916] Error analyzing host www.google.de
nzbhydra2> 
nzbhydra2> java.net.UnknownHostException: www.google.de
nzbhydra2>      at java.base/java.net.InetAddress$CachedLookup.get(InetAddress.java:988)
nzbhydra2>      at java.base/java.net.InetAddress.getAllByName0(InetAddress.java:1818)
nzbhydra2>      at java.base/java.net.InetAddress.getAllByName(InetAddress.java:1688)
nzbhydra2>      at java.base/java.net.InetAddress.getByName(InetAddress.java:1568)
nzbhydra2>      at org.nzbhydra.webaccess.HydraOkHttp3ClientHttpRequestFactory.isHostInLocalNetwork(HydraOkHttp3ClientHttpRequestFactory.java:260)
nzbhydra2>      at org.nzbhydra.webaccess.HydraOkHttp3ClientHttpRequestFactory.isUriToBeIgnoredByProxy(HydraOkHttp3ClientHttpRequestFactory.java:228)
nzbhydra2>      at java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:733)
nzbhydra2>      at org.mockito.internal.util.reflection.InstrumentationMemberAccessor$Dispatcher$ByteBuddy$dPcdbt5L.invokeWithArguments(Unknown Source)
nzbhydra2>      at org.mockito.internal.util.reflection.InstrumentationMemberAccessor.invoke(InstrumentationMemberAccessor.java:251)
nzbhydra2>      at org.mockito.internal.util.reflection.ModuleMemberAccessor.invoke(ModuleMemberAccessor.java:55)
nzbhydra2>      at org.mockito.internal.creation.bytebuddy.MockMethodAdvice.tryInvoke(MockMethodAdvice.java:314)
nzbhydra2>      at org.mockito.internal.creation.bytebuddy.MockMethodAdvice$RealMethodCall.invoke(MockMethodAdvice.java:234)
nzbhydra2>      at org.mockito.internal.invocation.InterceptedInvocation.callRealMethod(InterceptedInvocation.java:142)
nzbhydra2>      at org.mockito.internal.stubbing.answers.CallsRealMethods.answer(CallsRealMethods.java:45)
nzbhydra2>      at org.mockito.Answers.answer(Answers.java:90)
nzbhydra2> 
nzbhydra2> [INFO] Tests run: 7, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.087 s - in org.nzbhydra.webaccess.HydraOkHttp3ClientHttpRequestFactoryTest
nzbhydra2> -2026-01-11 14:48:11.807 ERROR --- [ionShutdownHook] o.n.database.DatabaseCompactOnShutdown   : Failed to compact H2 database on shutdown
nzbhydra2> 
nzbhydra2> java.lang.IllegalArgumentException: File system element for parameter 'file' does not exist: 'database/nzbhydra.mv.db'
nzbhydra2>      at org.apache.commons.io.FileUtils.requireExists(FileUtils.java:2701)
nzbhydra2>      at org.apache.commons.io.FileUtils.sizeOf(FileUtils.java:2822)
nzbhydra2>      at org.nzbhydra.database.DatabaseCompactOnShutdown.compactOnShutdown(DatabaseCompactOnShutdown.java:44)
nzbhydra2>      at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
nzbhydra2>      at java.base/java.lang.reflect.Method.invoke(Method.java:580)
nzbhydra2>      at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor$LifecycleMethod.invoke(InitDestroyAnnotationBeanPostProcessor.java:457)
nzbhydra2>      at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor$LifecycleMetadata.invokeDestroyMethods(InitDestroyAnnotationBeanPostProcessor.java:415)
nzbhydra2>      at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor.postProcessBeforeDestruction(InitDestroyAnnotationBeanPostProcessor.java:239)
nzbhydra2>      at org.springframework.beans.factory.support.DisposableBeanAdapter.destroy(DisposableBeanAdapter.java:191)
nzbhydra2>      at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.destroyBean(DefaultSingletonBeanRegistry.java:587)
nzbhydra2>      at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.destroySingleton(DefaultSingletonBeanRegistry.java:559)
nzbhydra2>      at org.springframework.beans.factory.support.DefaultListableBeanFactory.destroySingleton(DefaultListableBeanFactory.java:1189)
nzbhydra2>      at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.destroySingletons(DefaultSingletonBeanRegistry.java:520)
nzbhydra2>      at org.springframework.beans.factory.support.DefaultListableBeanFactory.destroySingletons(DefaultListableBeanFactory.java:1182)
nzbhydra2>      at org.springframework.context.support.AbstractApplicationContext.destroyBeans(AbstractApplicationContext.java:1118)
nzbhydra2> 
nzbhydra2> -2026-01-11 14:48:11.808  INFO --- [ionShutdownHook] org.nzbhydra.NzbHydra                    : Shutting down
nzbhydra2> -2026-01-11 14:48:11.808  INFO --- [ionShutdownHook] com.zaxxer.hikari.HikariDataSource       : HikariPool-9 - Shutdown initiated...
nzbhydra2> -2026-01-11 14:48:11.809  INFO --- [ionShutdownHook] com.zaxxer.hikari.HikariDataSource       : HikariPool-9 - Shutdown completed.
nzbhydra2> [INFO]
nzbhydra2> [INFO] Results:
nzbhydra2> [INFO]
nzbhydra2> [WARNING] Tests run: 314, Failures: 0, Errors: 0, Skipped: 13
nzbhydra2> [INFO]
nzbhydra2> [INFO]
nzbhydra2> [INFO] --- jar:3.0.0:jar (default-jar) @ core ---
nzbhydra2> [INFO] Building jar: /build/source/core/target/core-8.2.1.jar
nzbhydra2> [INFO]
nzbhydra2> [INFO] --- spring-boot:3.1.5:repackage (default) @ core ---
nzbhydra2> [INFO] Attaching repackaged archive /build/source/core/target/core-8.2.1-exec.jar with classifier exec
nzbhydra2> [INFO] ------------------------------------------------------------------------
nzbhydra2> [INFO] Reactor Summary:
nzbhydra2> [INFO]
nzbhydra2> [INFO] other 3.0.0 ........................................ SUCCESS [  0.001 s]
nzbhydra2> [INFO] nzbhydra2 8.2.1 .................................... SUCCESS [  0.000 s]
nzbhydra2> [INFO] shared 8.2.1 ....................................... SUCCESS [  0.001 s]
nzbhydra2> [INFO] mapping 8.2.1 ...................................... SUCCESS [  3.787 s]
nzbhydra2> [INFO] mockserver 3.1.0 ................................... SUCCESS [  1.296 s]
nzbhydra2> [INFO] sockslib 3.0.0 ..................................... SUCCESS [  0.661 s]
nzbhydra2> [INFO] core 8.2.1 ......................................... SUCCESS [ 28.520 s]
nzbhydra2> [INFO] ------------------------------------------------------------------------
nzbhydra2> [INFO] BUILD SUCCESS
nzbhydra2> [INFO] ------------------------------------------------------------------------
nzbhydra2> [INFO] Total time:  34.366 s
nzbhydra2> [INFO] Finished at: 2026-01-11T14:48:13Z
nzbhydra2> [INFO] ------------------------------------------------------------------------
nzbhydra2> buildPhase completed in 35 seconds
nzbhydra2> Running phase: checkPhase
nzbhydra2> no Makefile or custom checkPhase, doing nothing
nzbhydra2> Running phase: installPhase
nzbhydra2> Running phase: fixupPhase
nzbhydra2> shrinking RPATHs of ELF executables and libraries in /nix/store/v18mdhr2mnr0akb4rf0f8lxy679yspwn-nzbhydra2-8.2.1
nzbhydra2> checking for references to /build/ in /nix/store/v18mdhr2mnr0akb4rf0f8lxy679yspwn-nzbhydra2-8.2.1...
nzbhydra2> patching script interpreter paths in /nix/store/v18mdhr2mnr0akb4rf0f8lxy679yspwn-nzbhydra2-8.2.1
nzbhydra2> stripping (with command strip and flags -S -p) in  /nix/store/v18mdhr2mnr0akb4rf0f8lxy679yspwn-nzbhydra2-8.2.1/lib /nix/store/v18mdhr2mnr0akb4rf0f8lxy679yspwn-nzbhydra2-8.2.1/bin
```
