From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openapi-generator-cli: build from source
Date: Tue, 23 Sep 2025 17:17:05 +0000
Message-ID: <445369.c3324904348@nixpkgs.nixlore.dev>
In-Reply-To: <445369@nixpkgs.nixlore.dev>
References: <445369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445369#issuecomment-3324904348
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445369`
Commit: `83da69b2718952a6c25cf3abddafe20ec32b5f17`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openapi-generator-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openapi-generator-cli

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- openapi-generator-cli

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- openapi-generator-cli

---

Error logs: `x86_64-darwin`

openapi-generator-cli
<pre>    at com.gradle.maven.internal.DevelocityLifecycleManager.afterSessionStart (SourceFile:253)
    at org.apache.maven.DefaultMaven.doExecute (DefaultMaven.java:188)
    at org.apache.maven.DefaultMaven.doExecute (DefaultMaven.java:173)
    at org.apache.maven.DefaultMaven.execute (DefaultMaven.java:101)
    at org.apache.maven.cli.MavenCli.execute (MavenCli.java:906)
    at org.apache.maven.cli.MavenCli.doMain (MavenCli.java:283)
    at org.apache.maven.cli.MavenCli.main (MavenCli.java:206)
    at jdk.internal.reflect.DirectMethodHandleAccessor.invoke (DirectMethodHandleAccessor.java:103)
    at java.lang.reflect.Method.invoke (Method.java:580)
    at org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced (Launcher.java:255)
    at org.codehaus.plexus.classworlds.launcher.Launcher.launch (Launcher.java:201)
    at org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode (Launcher.java:361)
    at org.codehaus.plexus.classworlds.launcher.Launcher.main (Launcher.java:314)
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/InternalErrorException
</pre>

---

Error logs: `aarch64-darwin`

openapi-generator-cli
<pre>    at com.gradle.maven.cache.extension.b.f$$FastClassByGuice$$184373105.GUICE$TRAMPOLINE (<generated>)
    at com.gradle.maven.cache.extension.b.f$$FastClassByGuice$$184373105.apply (<generated>)
    at com.google.inject.internal.DefaultConstructionProxyFactory$FastClassProxy.newInstance (DefaultConstructionProxyFactory.java:82)
    at com.google.inject.internal.ConstructorInjector.provision (ConstructorInjector.java:114)
    at com.google.inject.internal.ConstructorInjector.access$000 (ConstructorInjector.java:33)
    at com.google.inject.internal.ConstructorInjector$1.call (ConstructorInjector.java:98)
    at com.google.inject.internal.ProvisionListenerStackCallback$Provision.provision (ProvisionListenerStackCallback.java:109)
    at org.eclipse.sisu.bean.BeanScheduler$CycleActivator.onProvision (BeanScheduler.java:232)
    at com.google.inject.internal.ProvisionListenerStackCallback$Provision.provision (ProvisionListenerStackCallback.java:117)
    at com.google.inject.internal.ProvisionListenerStackCallback.provision (ProvisionListenerStackCallback.java:66)
    at com.google.inject.internal.ConstructorInjector.construct (ConstructorInjector.java:93)
    at com.google.inject.internal.ConstructorBindingImpl$Factory.get (ConstructorBindingImpl.java:300)
    at com.google.inject.internal.ProviderToInternalFactoryAdapter.get (ProviderToInternalFactoryAdapter.java:40)
    at com.gradle.maven.common.d.b.lambda$scope$1 (SourceFile:25)
    at com.gradle.maven.extension.internal.dep.com.google.common.cache.LocalCache.lambda$computeIfAbsent$0 (SourceFile:4276)
    at com.gradle.maven.extension.internal.dep.com.google.common.cache.LocalCache$LoadingValueReference.compute (SourceFile:3611)
    at com.gradle.maven.extension.internal.dep.com.google.common.cache.LocalCache$Segment.compute (SourceFile:2281)
    at com.gradle.maven.extension.internal.dep.com.google.common.cache.LocalCache.compute (SourceFile:4269)
    at com.gradle.maven.extension.internal.dep.com.google.common.cache.LocalCache.computeIfAbsent (SourceFile:4276)
    at com.gradle.maven.common.d.b.a (Sourc</pre>
