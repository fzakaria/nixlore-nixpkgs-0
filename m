From: "Mustlane" <Mustlane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: josm: Error when opening the project with `Urban Eye 3D` (successor of Kendzi3D) enabled.
Date: Mon, 27 Jul 2026 14:03:46 +0000
Message-ID: <546310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546310
X-GitHub-Login: Mustlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The problem appears as soon as the .osm file is opened.

### Steps to reproduce

1. Enable urbaneye3d plugin.
2. Restart the application.
3. Open the .osm file.
4. Get a crash.

### Expected behaviour

The plugin is supposed to work.

### Screenshots

_No response_

### Relevant log output
```console
{{{
Relative:URL: ^/trunk
Repository:UUID: 0c6e7542-c601-0410-84e7-c038aed88b3b
Last:Changed Date: 2026-03-28 20:28:41 +0100 (Sat, 28 Mar 2026)
Revision:19555
Build-Date:2026-03-29 01:30:57
URL:https://josm.openstreetmap.de/svn/trunk

Identification: JOSM/1.5 (19555 en) Linux NixOS 26.11 (Zokor)
Memory Usage: 346 MB / 3984 MB (69 MB allocated, but free)
Java version: 21.0.12+2-nixos, N/A, OpenJDK 64-Bit Server VM
Look and Feel: javax.swing.plaf.metal.MetalLookAndFeel
Screen: :0.0 1920x1080x[Multi depth]@60Hz (scaling 1.00×1.00)
Maximum Screen Size: 1920×1080
Best cursor sizes: 16×16→16×16, 32×32→32×32
Environment variable LANG: en_US.UTF-8
System property file.encoding: UTF-8
System property sun.jnu.encoding: UTF-8
Locale info: en_US
Numbers with default locale: 1234567890 -> 1234567890
Desktop environment: sway
VM arguments: [--add-exports=java.base/sun.security.action=ALL-UNNAMED, --add-exports=java.desktop/com.sun.imageio.plugins.jpeg=ALL-UNNAMED, --add-exports=java.desktop/com.sun.imageio.spi=ALL-UNNAMED, -Djosm.restart=true, -Djava.net.useSystemProxies=true, -Dawt.useSystemAAFontSettings=gasp]
Dataset consistency test: No problems found

Plugins:
+ PicLayer (273)
+ indoorhelper (266)
+ urbaneye3d (2.4.2)

Map paint styles:
+ <josm.userdata>/plugins/indoorhelper/resources/sit.mapcss

Last errors/warnings:
- 00012.548 E: Handled by bug report queue: org.openstreetmap.josm.plugins.PluginException: An error occurred in plugin urbaneye3d. Cause: java.lang.reflect.InvocationTargetException. Cause: java.lang.UnsatisfiedLinkError: Couldn't load library 'gluegen_rt' generically including [/nix/store/0vsyi3ll34n145g0n8nc8d4s4fs1f3kq-libxxf86vm-1.1.7/lib], nor as [/nix/store/0vsyi3ll34n145g0n8nc8d4s4fs1f3kq-libxxf86vm-1.1.7/lib/libgluegen_rt.so, /usr/java/packages/lib/libgluegen_rt.so, /usr/lib64/libgluegen_rt.so, /lib64/libgluegen_rt.so, /lib/libgluegen_rt.so, /usr/lib/libgluegen_rt.so, ${HOME}/libgluegen_rt.so, ${HOME}/natives/linux-amd64/libgluegen_rt.so]



=== REPORTED CRASH DATA ===
BugReportExceptionHandler#handleException:
No data collected.

Warning issued by: BugReportExceptionHandler#handleException

=== STACK TRACE ===
Thread: AWT-EventQueue-0 (32) of main
org.openstreetmap.josm.plugins.PluginException: An error occurred in plugin urbaneye3d
	at org.openstreetmap.josm.plugins.PluginProxy.handlePluginException(PluginProxy.java:60)
	at org.openstreetmap.josm.plugins.PluginProxy.mapFrameInitialized(PluginProxy.java:71)
	at org.openstreetmap.josm.gui.MainPanel.updateContent(MainPanel.java:80)
	at org.openstreetmap.josm.gui.MainPanel$1.beforeFirstLayerAdded(MainPanel.java:157)
	at org.openstreetmap.josm.gui.layer.MainLayerManager.realAddLayer(MainLayerManager.java:324)
	at org.openstreetmap.josm.gui.layer.LayerManager.lambda$addLayer$0(LayerManager.java:221)
	at java.desktop/java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:308)
	at java.desktop/java.awt.EventQueue.dispatchEventImpl(EventQueue.java:773)
	at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:720)
	at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:714)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
	at java.base/java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:87)
	at java.desktop/java.awt.EventQueue.dispatchEvent(EventQueue.java:742)
	at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203)
	at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124)
	at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:117)
	at java.desktop/java.awt.WaitDispatchSupport$2.run(WaitDispatchSupport.java:191)
	at java.desktop/java.awt.WaitDispatchSupport$4.run(WaitDispatchSupport.java:236)
	at java.desktop/java.awt.WaitDispatchSupport$4.run(WaitDispatchSupport.java:234)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:319)
	at java.desktop/java.awt.WaitDispatchSupport.enter(WaitDispatchSupport.java:234)
	at java.desktop/java.awt.Dialog.show(Dialog.java:1079)
	at java.desktop/java.awt.Component.show(Component.java:1728)
	at java.desktop/java.awt.Component.setVisible(Component.java:1675)
	at java.desktop/java.awt.Window.setVisible(Window.java:1036)
	at java.desktop/java.awt.Dialog.setVisible(Dialog.java:1015)
	at org.openstreetmap.josm.gui.progress.swing.PleaseWaitProgressMonitor.lambda$doBeginTask$3(PleaseWaitProgressMonitor.java:255)
	at org.openstreetmap.josm.gui.progress.swing.PleaseWaitProgressMonitor.lambda$doInEDT$0(PleaseWaitProgressMonitor.java:113)
	at java.desktop/java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:318)
	at java.desktop/java.awt.EventQueue.dispatchEventImpl(EventQueue.java:773)
	at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:720)
	at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:714)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
	at java.base/java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:87)
	at java.desktop/java.awt.EventQueue.dispatchEvent(EventQueue.java:742)
	at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203)
	at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124)
	at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113)
	at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109)
	at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101)
	at java.desktop/java.awt.EventDispatchThread.run(EventDispatchThread.java:90)
Caused by: java.lang.reflect.InvocationTargetException
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:118)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at org.openstreetmap.josm.plugins.PluginProxy.mapFrameInitialized(PluginProxy.java:66)
	... 39 more
Caused by: java.lang.UnsatisfiedLinkError: Couldn't load library 'gluegen_rt' generically including [/nix/store/0vsyi3ll34n145g0n8nc8d4s4fs1f3kq-libxxf86vm-1.1.7/lib], nor as [/nix/store/0vsyi3ll34n145g0n8nc8d4s4fs1f3kq-libxxf86vm-1.1.7/lib/libgluegen_rt.so, /usr/java/packages/lib/libgluegen_rt.so, /usr/lib64/libgluegen_rt.so, /lib64/libgluegen_rt.so, /lib/libgluegen_rt.so, /usr/lib/libgluegen_rt.so, /home/mustlane/libgluegen_rt.so, /home/mustlane/natives/linux-amd64/libgluegen_rt.so]
	at com.jogamp.common.jvm.JNILibLoaderBase.loadLibraryInternal(JNILibLoaderBase.java:634)
	at com.jogamp.common.jvm.JNILibLoaderBase.access$000(JNILibLoaderBase.java:64)
	at com.jogamp.common.jvm.JNILibLoaderBase$DefaultAction.loadLibrary(JNILibLoaderBase.java:107)
	at com.jogamp.common.jvm.JNILibLoaderBase.loadLibrary(JNILibLoaderBase.java:488)
	at com.jogamp.common.os.DynamicLibraryBundle$GlueJNILibLoader.loadLibrary(DynamicLibraryBundle.java:427)
	at com.jogamp.common.os.Platform$1.run(Platform.java:321)
	at com.jogamp.common.util.SecurityUtil.doPrivileged(SecurityUtil.java:80)
	at com.jogamp.common.os.Platform.<clinit>(Platform.java:290)
	at com.jogamp.opengl.GLProfile.<clinit>(GLProfile.java:154)
	at com.jogamp.opengl.awt.GLJPanel.<init>(GLJPanel.java:363)
	at com.jogamp.opengl.awt.GLJPanel.<init>(GLJPanel.java:337)
	at com.jogamp.opengl.awt.GLJPanel.<init>(GLJPanel.java:325)
	at ru.zkir.urbaneye3d.Renderer3D.<init>(Renderer3D.java:85)
	at ru.zkir.urbaneye3d.DialogWindow3D.<init>(DialogWindow3D.java:62)
	at ru.zkir.urbaneye3d.UrbanEye3dPlugin.mapFrameInitialized(UrbanEye3dPlugin.java:58)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	... 41 more

=== RUNNING THREADS ===
Thread: Weak reference cleaner (43) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionNode.block(AbstractQueuedSynchronizer.java:519)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.unmanagedBlock(ForkJoinPool.java:3780)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.managedBlock(ForkJoinPool.java:3725)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.await(AbstractQueuedSynchronizer.java:1746)
java.base@21.0.12/java.lang.ref.ReferenceQueue.await(ReferenceQueue.java:67)
java.base@21.0.12/java.lang.ref.ReferenceQueue.remove0(ReferenceQueue.java:158)
java.base@21.0.12/java.lang.ref.ReferenceQueue.remove(ReferenceQueue.java:234)
app//org.openstreetmap.josm.tools.ListenableWeakReference.clean(ListenableWeakReference.java:60)
app//org.openstreetmap.josm.tools.ListenableWeakReference$$Lambda/0x000079fcfc334900.run(Unknown Source)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: ForkJoinPool.commonPool-worker-1 (48) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: Image Fetcher 1 (77) of main
java.base@21.0.12/java.lang.Object.wait0(Native Method)
java.base@21.0.12/java.lang.Object.wait(Object.java:366)
java.desktop@21.0.12/sun.awt.image.ImageFetcher.nextImage(ImageFetcher.java:154)
java.desktop@21.0.12/sun.awt.image.ImageFetcher.fetchloop(ImageFetcher.java:207)
java.desktop@21.0.12/sun.awt.image.ImageFetcher.run(ImageFetcher.java:176)

Thread: Reference Handler (9) of system
java.base@21.0.12/java.lang.ref.Reference.waitForReferencePendingList(Native Method)
java.base@21.0.12/java.lang.ref.Reference.processPendingReferences(Reference.java:246)
java.base@21.0.12/java.lang.ref.Reference$ReferenceHandler.run(Reference.java:208)

Thread: changeset-updater-0 (75) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.parkNanos(LockSupport.java:269)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.awaitNanos(AbstractQueuedSynchronizer.java:1797)
java.base@21.0.12/java.util.concurrent.ScheduledThreadPoolExecutor$DelayedWorkQueue.take(ScheduledThreadPoolExecutor.java:1182)
java.base@21.0.12/java.util.concurrent.ScheduledThreadPoolExecutor$DelayedWorkQueue.take(ScheduledThreadPoolExecutor.java:899)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.getTask(ThreadPoolExecutor.java:1070)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1130)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: ForkJoinPool.commonPool-worker-7 (54) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: ForkJoinPool.commonPool-worker-5 (52) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: Timer-0 (79) of main
java.base@21.0.12/java.lang.Object.wait0(Native Method)
java.base@21.0.12/java.lang.Object.wait(Object.java:366)
java.base@21.0.12/java.util.TimerThread.mainLoop(Timer.java:563)
java.base@21.0.12/java.util.TimerThread.run(Timer.java:516)

Thread: AWT-XAWT (30) of system
java.desktop@21.0.12/sun.awt.X11.XToolkit.waitForEvents(Native Method)
java.desktop@21.0.12/sun.awt.X11.XToolkit.run(XToolkit.java:687)
java.desktop@21.0.12/sun.awt.X11.XToolkit.run(XToolkit.java:651)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: ForkJoinPool.commonPool-worker-11 (58) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: JCS-ElementEventQueue-Thread-1 (69) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionNode.block(AbstractQueuedSynchronizer.java:519)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.unmanagedBlock(ForkJoinPool.java:3780)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.managedBlock(ForkJoinPool.java:3725)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.await(AbstractQueuedSynchronizer.java:1746)
java.base@21.0.12/java.util.concurrent.LinkedBlockingQueue.take(LinkedBlockingQueue.java:435)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.getTask(ThreadPoolExecutor.java:1070)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1130)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: RemoteControl HTTP Server (72) of main
java.base@21.0.12/sun.nio.ch.Net.accept(Native Method)
java.base@21.0.12/sun.nio.ch.NioSocketImpl.accept(NioSocketImpl.java:748)
java.base@21.0.12/java.net.ServerSocket.implAccept(ServerSocket.java:698)
java.base@21.0.12/java.net.ServerSocket.platformImplAccept(ServerSocket.java:663)
java.base@21.0.12/java.net.ServerSocket.implAccept(ServerSocket.java:639)
java.base@21.0.12/java.net.ServerSocket.implAccept(ServerSocket.java:585)
java.base@21.0.12/java.net.ServerSocket.accept(ServerSocket.java:543)
app//org.openstreetmap.josm.io.remotecontrol.RemoteControlHttpServer.run(RemoteControlHttpServer.java:104)

Thread: TimerQueue (40) of system
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionNode.block(AbstractQueuedSynchronizer.java:519)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.unmanagedBlock(ForkJoinPool.java:3780)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.managedBlock(ForkJoinPool.java:3725)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.await(AbstractQueuedSynchronizer.java:1746)
java.base@21.0.12/java.util.concurrent.DelayQueue.take(DelayQueue.java:242)
java.desktop@21.0.12/javax.swing.TimerQueue.run(TimerQueue.java:165)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: Finalizer (10) of system
java.base@21.0.12/java.lang.Object.wait0(Native Method)
java.base@21.0.12/java.lang.Object.wait(Object.java:366)
java.base@21.0.12/java.lang.Object.wait(Object.java:339)
java.base@21.0.12/java.lang.ref.NativeReferenceQueue.await(NativeReferenceQueue.java:48)
java.base@21.0.12/java.lang.ref.ReferenceQueue.remove0(ReferenceQueue.java:158)
java.base@21.0.12/java.lang.ref.NativeReferenceQueue.remove(NativeReferenceQueue.java:89)
java.base@21.0.12/java.lang.ref.Finalizer$FinalizerThread.run(Finalizer.java:173)

Thread: Common-Cleaner (19) of InnocuousThreadGroup
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.parkNanos(LockSupport.java:269)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.await(AbstractQueuedSynchronizer.java:1886)
java.base@21.0.12/java.lang.ref.ReferenceQueue.await(ReferenceQueue.java:71)
java.base@21.0.12/java.lang.ref.ReferenceQueue.remove0(ReferenceQueue.java:143)
java.base@21.0.12/java.lang.ref.ReferenceQueue.remove(ReferenceQueue.java:218)
java.base@21.0.12/jdk.internal.ref.CleanerImpl.run(CleanerImpl.java:140)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)
java.base@21.0.12/jdk.internal.misc.InnocuousThread.run(InnocuousThread.java:186)

Thread: AWT-Shutdown (33) of system
java.base@21.0.12/java.lang.Object.wait0(Native Method)
java.base@21.0.12/java.lang.Object.wait(Object.java:366)
java.base@21.0.12/java.lang.Object.wait(Object.java:339)
java.desktop@21.0.12/sun.awt.AWTAutoShutdown.run(AWTAutoShutdown.java:291)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: Java2D Disposer (27) of system
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionNode.block(AbstractQueuedSynchronizer.java:519)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.unmanagedBlock(ForkJoinPool.java:3780)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.managedBlock(ForkJoinPool.java:3725)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.await(AbstractQueuedSynchronizer.java:1746)
java.base@21.0.12/java.lang.ref.ReferenceQueue.await(ReferenceQueue.java:67)
java.base@21.0.12/java.lang.ref.ReferenceQueue.remove0(ReferenceQueue.java:158)
java.base@21.0.12/java.lang.ref.ReferenceQueue.remove(ReferenceQueue.java:234)
java.desktop@21.0.12/sun.java2d.Disposer.run(Disposer.java:145)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: ForkJoinPool.commonPool-worker-6 (53) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: Image Fetcher 0 (71) of main
java.base@21.0.12/java.lang.Object.wait0(Native Method)
java.base@21.0.12/java.lang.Object.wait(Object.java:366)
java.desktop@21.0.12/sun.awt.image.ImageFetcher.nextImage(ImageFetcher.java:154)
java.desktop@21.0.12/sun.awt.image.ImageFetcher.fetchloop(ImageFetcher.java:207)
java.desktop@21.0.12/sun.awt.image.ImageFetcher.run(ImageFetcher.java:176)

Thread: Notification Thread (18) of system

Thread: ForkJoinPool.commonPool-worker-2 (49) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: Map Status Collector (87) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionNode.block(AbstractQueuedSynchronizer.java:519)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.unmanagedBlock(ForkJoinPool.java:3780)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.managedBlock(ForkJoinPool.java:3725)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.await(AbstractQueuedSynchronizer.java:1746)
java.base@21.0.12/java.util.concurrent.LinkedBlockingQueue.take(LinkedBlockingQueue.java:435)
app//org.openstreetmap.josm.gui.MapStatus$Collector.run(MapStatus.java:441)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: Signal Dispatcher (11) of system

Thread: main-worker-0 (31) of main
java.base@21.0.12/java.lang.Object.wait0(Native Method)
java.base@21.0.12/java.lang.Object.wait(Object.java:366)
java.base@21.0.12/java.lang.Object.wait(Object.java:339)
java.desktop@21.0.12/java.awt.EventQueue.invokeAndWait(EventQueue.java:1365)
java.desktop@21.0.12/java.awt.EventQueue.invokeAndWait(EventQueue.java:1346)
java.desktop@21.0.12/javax.swing.SwingUtilities.invokeAndWait(SwingUtilities.java:1480)
app//org.openstreetmap.josm.gui.util.GuiHelper.runInEDTAndWaitWithException(GuiHelper.java:250)
app//org.openstreetmap.josm.gui.layer.LayerManager.addLayer(LayerManager.java:221)
app//org.openstreetmap.josm.gui.layer.LayerManager.addLayer(LayerManager.java:210)
app//org.openstreetmap.josm.gui.io.importexport.OsmImporter.importData(OsmImporter.java:102)
app//org.openstreetmap.josm.gui.io.importexport.OsmImporter.importData(OsmImporter.java:82)
app//org.openstreetmap.josm.gui.io.importexport.FileImporter.importDataHandleExceptions(FileImporter.java:103)
app//org.openstreetmap.josm.actions.OpenFileAction$OpenFileTask.importData(OpenFileAction.java:426)
app//org.openstreetmap.josm.actions.OpenFileAction$OpenFileTask.realRun(OpenFileAction.java:354)
app//org.openstreetmap.josm.gui.PleaseWaitRunnable.doRealRun(PleaseWaitRunnable.java:94)
app//org.openstreetmap.josm.gui.PleaseWaitRunnable.run(PleaseWaitRunnable.java:142)
java.base@21.0.12/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:572)
java.base@21.0.12/java.util.concurrent.FutureTask.run(FutureTask.java:317)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: AWT-EventQueue-0 (32) of main
Stacktrace see above.

Thread: ForkJoinPool.commonPool-worker-10 (57) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: ForkJoinPool.commonPool-worker-3 (50) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: ForkJoinPool.commonPool-worker-9 (56) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.parkUntil(LockSupport.java:449)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1891)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: FileSystemWatchService (41) of main
java.base@21.0.12/sun.nio.fs.LinuxWatchService.poll(Native Method)
java.base@21.0.12/sun.nio.fs.LinuxWatchService$Poller.run(LinuxWatchService.java:307)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: ForkJoinPool.commonPool-worker-4 (51) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: CacheEventQueue.QProcessor-TMS_BLOCK_v2Thread-2 (70) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionNode.block(AbstractQueuedSynchronizer.java:519)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.unmanagedBlock(ForkJoinPool.java:3780)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.managedBlock(ForkJoinPool.java:3725)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.await(AbstractQueuedSynchronizer.java:1746)
java.base@21.0.12/java.util.concurrent.LinkedBlockingQueue.take(LinkedBlockingQueue.java:435)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.getTask(ThreadPoolExecutor.java:1070)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1130)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: DestroyJavaVM (76) of main

Thread: message-notifier-0 (74) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.parkNanos(LockSupport.java:269)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.awaitNanos(AbstractQueuedSynchronizer.java:1797)
java.base@21.0.12/java.util.concurrent.ScheduledThreadPoolExecutor$DelayedWorkQueue.take(ScheduledThreadPoolExecutor.java:1182)
java.base@21.0.12/java.util.concurrent.ScheduledThreadPoolExecutor$DelayedWorkQueue.take(ScheduledThreadPoolExecutor.java:899)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.getTask(ThreadPoolExecutor.java:1070)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1130)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: File Watcher (42) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionNode.block(AbstractQueuedSynchronizer.java:519)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.unmanagedBlock(ForkJoinPool.java:3780)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.managedBlock(ForkJoinPool.java:3725)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.await(AbstractQueuedSynchronizer.java:1746)
java.base@21.0.12/java.util.concurrent.LinkedBlockingDeque.takeFirst(LinkedBlockingDeque.java:485)
java.base@21.0.12/java.util.concurrent.LinkedBlockingDeque.take(LinkedBlockingDeque.java:673)
java.base@21.0.12/sun.nio.fs.AbstractWatchService.take(AbstractWatchService.java:118)
app//org.openstreetmap.josm.io.FileWatcher.processEvents(FileWatcher.java:120)
app//org.openstreetmap.josm.io.FileWatcher$$Lambda/0x000079fcfc2bc848.run(Unknown Source)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)

Thread: ForkJoinPool.commonPool-worker-8 (55) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.awaitWork(ForkJoinPool.java:1893)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1809)
java.base@21.0.12/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)

Thread: Timer-1 (86) of main
java.base@21.0.12/java.lang.Object.wait0(Native Method)
java.base@21.0.12/java.lang.Object.wait(Object.java:366)
java.base@21.0.12/java.lang.Object.wait(Object.java:339)
java.base@21.0.12/java.util.TimerThread.mainLoop(Timer.java:537)
java.base@21.0.12/java.util.TimerThread.run(Timer.java:516)

Thread: Keep-Alive-Timer (46) of InnocuousThreadGroup
java.base@21.0.12/java.lang.Thread.sleep0(Native Method)
java.base@21.0.12/java.lang.Thread.sleep(Thread.java:509)
java.base@21.0.12/sun.net.www.http.KeepAliveCache.run(KeepAliveCache.java:238)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)
java.base@21.0.12/jdk.internal.misc.InnocuousThread.run(InnocuousThread.java:186)

Thread: image-fetcher-0 (65) of main
java.base@21.0.12/jdk.internal.misc.Unsafe.park(Native Method)
java.base@21.0.12/java.util.concurrent.locks.LockSupport.park(LockSupport.java:371)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionNode.block(AbstractQueuedSynchronizer.java:519)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.unmanagedBlock(ForkJoinPool.java:3780)
java.base@21.0.12/java.util.concurrent.ForkJoinPool.managedBlock(ForkJoinPool.java:3725)
java.base@21.0.12/java.util.concurrent.locks.AbstractQueuedSynchronizer$ConditionObject.await(AbstractQueuedSynchronizer.java:1746)
java.base@21.0.12/java.util.concurrent.LinkedBlockingQueue.take(LinkedBlockingQueue.java:435)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.getTask(ThreadPoolExecutor.java:1070)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1130)
java.base@21.0.12/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
java.base@21.0.12/java.lang.Thread.runWith(Thread.java:1596)
java.base@21.0.12/java.lang.Thread.run(Thread.java:1583)
}}}
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.0, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@rycee @sikmir @starsep

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546310
