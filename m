From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convertwithmoss: init at 20.3.0
Date: Sat, 05 Sep 2026 20:01:21 +0000
Message-ID: <470158.c5554423332@nixpkgs.nixlore.dev>
In-Reply-To: <470158@nixpkgs.nixlore.dev>
References: <470158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470158#issuecomment-5554423332
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds, but I can't seem to launch it.
```
9月 06, 2026 5:00:05 午前 com.sun.javafx.application.PlatformImpl startup
警告: Unsupported JavaFX configuration: classes were loaded from 'unnamed module @6034173f'
WARNING: A restricted method in java.lang.System has been called
WARNING: java.lang.System::load has been called by com.sun.glass.utils.NativeLibLoader in an unnamed module (file:/nix/store/4daasxv0722kw4jkaqj4a2zd2j90rrn8-convertwithmoss-16.5.1/share/convertwithmoss/javafx-graphics-25.0.2-linux.jar)
WARNING: Use --enable-native-access=ALL-UNNAMED to avoid a warning for callers in this module
WARNING: Restricted methods will be blocked in a future release unless native access is enabled

Loading library prism_es2 from resource failed: java.lang.UnsatisfiedLinkError: /home/l1npengtul/.openjfx/cache/25.0.2+4/amd64/libprism_es2.so: /home/l1npengtul/.openjfx/cache/25.0.2+4/amd64/libprism_es2.so: 동적 오브젝트의 세그먼트를 매핑하는 실패
java.lang.UnsatisfiedLinkError: /home/l1npengtul/.openjfx/cache/25.0.2+4/amd64/libprism_es2.so: /home/l1npengtul/.openjfx/cache/25.0.2+4/amd64/libprism_es2.so: 동적 오브젝트의 세그먼트를 매핑하는 실패
        at java.base/jdk.internal.loader.NativeLibraries.load(Native Method)
        at java.base/jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open(NativeLibraries.java:321)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:187)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:129)
        at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2245)
        at java.base/java.lang.Runtime.load0(Runtime.java:767)
        at java.base/java.lang.System.load(System.java:1647)
        at com.sun.glass.utils.NativeLibLoader.installLibraryFromResource(NativeLibLoader.java:212)
        at com.sun.glass.utils.NativeLibLoader.loadLibraryFromResource(NativeLibLoader.java:192)
        at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal(NativeLibLoader.java:134)
        at com.sun.glass.utils.NativeLibLoader.loadLibrary(NativeLibLoader.java:55)
        at com.sun.prism.es2.ES2Pipeline.<clinit>(ES2Pipeline.java:59)
        at java.base/java.lang.Class.forName0(Native Method)
        at java.base/java.lang.Class.forName(Class.java:467)
        at java.base/java.lang.Class.forName(Class.java:458)
        at com.sun.prism.GraphicsPipeline.createPipeline(GraphicsPipeline.java:222)
        at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.init(QuantumRenderer.java:88)
        at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.run(QuantumRenderer.java:121)
        at java.base/java.lang.Thread.run(Thread.java:1474)
Loading library prism_sw from resource failed: java.lang.UnsatisfiedLinkError: /home/l1npengtul/.openjfx/cache/25.0.2+4/amd64/libprism_sw.so: /home/l1npengtul/.openjfx/cache/25.0.2+4/amd64/libprism_sw.so: 동적 오브젝트의 세그먼트를 매핑하는 실패
java.lang.UnsatisfiedLinkError: /home/l1npengtul/.openjfx/cache/25.0.2+4/amd64/libprism_sw.so: /home/l1npengtul/.openjfx/cache/25.0.2+4/amd64/libprism_sw.so: 동적 오브젝트의 세그먼트를 매핑하는 실패
        at java.base/jdk.internal.loader.NativeLibraries.load(Native Method)
        at java.base/jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open(NativeLibraries.java:321)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:187)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:129)
        at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2245)
        at java.base/java.lang.Runtime.load0(Runtime.java:767)
        at java.base/java.lang.System.load(System.java:1647)
        at com.sun.glass.utils.NativeLibLoader.installLibraryFromResource(NativeLibLoader.java:212)
        at com.sun.glass.utils.NativeLibLoader.loadLibraryFromResource(NativeLibLoader.java:192)
        at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal(NativeLibLoader.java:134)
        at com.sun.glass.utils.NativeLibLoader.loadLibrary(NativeLibLoader.java:55)
        at com.sun.prism.sw.SWPipeline.<clinit>(SWPipeline.java:42)
        at java.base/java.lang.Class.forName0(Native Method)
        at java.base/java.lang.Class.forName(Class.java:467)
        at java.base/java.lang.Class.forName(Class.java:458)
        at com.sun.prism.GraphicsPipeline.createPipeline(GraphicsPipeline.java:222)
        at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.init(QuantumRenderer.java:88)
        at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.run(QuantumRenderer.java:121)
        at java.base/java.lang.Thread.run(Thread.java:1474)
Graphics Device initialization failed for :  es2, sw
Error initializing QuantumRenderer: no suitable pipeline found
java.lang.RuntimeException: java.lang.RuntimeException: Error initializing QuantumRenderer: no suitable pipeline found
        at com.sun.javafx.tk.quantum.QuantumRenderer.getInstance(QuantumRenderer.java:272)
        at com.sun.javafx.tk.quantum.QuantumToolkit.init(QuantumToolkit.java:233)
        at com.sun.javafx.tk.Toolkit.getToolkit(Toolkit.java:251)
        at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:279)
        at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:159)
        at com.sun.javafx.application.LauncherImpl.startToolkit(LauncherImpl.java:657)
        at com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:677)
        at com.sun.javafx.application.LauncherImpl.lambda$launchApplication$0(LauncherImpl.java:202)
        at java.base/java.lang.Thread.run(Thread.java:1474)
Caused by: java.lang.RuntimeException: Error initializing QuantumRenderer: no suitable pipeline found
        at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.init(QuantumRenderer.java:91)
        at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.run(QuantumRenderer.java:121)
        ... 1 more
Exception in thread "main" java.lang.RuntimeException: No toolkit found
        at com.sun.javafx.tk.Toolkit.getToolkit(Toolkit.java:263)
        at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:279)
        at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:159)
        at com.sun.javafx.application.LauncherImpl.startToolkit(LauncherImpl.java:657)
        at com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:677)
        at com.sun.javafx.application.LauncherImpl.lambda$launchApplication$0(LauncherImpl.java:202)
        at java.base/java.lang.Thread.run(Thread.java:1474)
```
