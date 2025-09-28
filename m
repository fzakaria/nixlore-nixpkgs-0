From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsam-basic: 5.3.2 -> 5.4.1
Date: Sun, 28 Sep 2025 22:20:43 +0000
Message-ID: <446319.c3344332212@nixpkgs.nixlore.dev>
In-Reply-To: <446319@nixpkgs.nixlore.dev>
References: <446319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446319#issuecomment-3344332212
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, there's some issue launching the application:
```
INFO 18:20:00.054 org.pdfsam.gui.PdfsamApp.init [JavaFX-Launcher] Starting...
Sep 28, 2025 6:20:00 PM java.util.prefs.FileSystemPreferences$1 run
INFO: Created user preferences directory.
INFO 18:20:00.334 org.sejda.core.context.DefaultSejdaConfiguration.<init> [JavaFX Application Thread] Configuring Sejda 5.1.13
Exception in Application start method
INFO 18:20:00.612 org.pdfsam.gui.PdfsamApp.stop [JavaFX Application Thread] Closing PDFsam...
ERROR 18:20:00.633 org.pdfsam.gui.UncaughtExceptionLogger.uncaughtException [main] Unexpected error: java.lang.RuntimeException: Exception in Application start method
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:893)
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
        at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.lang.NoSuchMethodError: 'javafx.application.Platform$Preferences javafx.application.Platform.getPreferences()'
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.theme.Themes.defaultTheme(Themes.java:66)
        at java.base/java.util.Optional.orElseGet(Optional.java:364)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.theme.Themes.getOrDefault(Themes.java:50)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.initTheme(PdfsamApp.java:185)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.initScene(PdfsamApp.java:174)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.start(PdfsamApp.java:117)
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication1$9(LauncherImpl.java:839)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runAndWait$12(PlatformImpl.java:483)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$10(PlatformImpl.java:456)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$11(PlatformImpl.java:455)
        at javafx.graphics/com.sun.glass.ui.InvokeLaterDispatcher$Future.run(InvokeLaterDispatcher.java:95)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication._runLoop(Native Method)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication.lambda$runLoop$10(GtkApplication.java:263)
        ... 1 morejava.lang.RuntimeException: Exception in Application start method
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:893)
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
        at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.lang.NoSuchMethodError: 'javafx.application.Platform$Preferences javafx.application.Platform.getPreferences()'
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.theme.Themes.defaultTheme(Themes.java:66)
        at java.base/java.util.Optional.orElseGet(Optional.java:364)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.theme.Themes.getOrDefault(Themes.java:50)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.initTheme(PdfsamApp.java:185)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.initScene(PdfsamApp.java:174)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.start(PdfsamApp.java:117)
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication1$9(LauncherImpl.java:839)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runAndWait$12(PlatformImpl.java:483)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$10(PlatformImpl.java:456)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$11(PlatformImpl.java:455)
        at javafx.graphics/com.sun.glass.ui.InvokeLaterDispatcher$Future.run(InvokeLaterDispatcher.java:95)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication._runLoop(Native Method)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication.lambda$runLoop$10(GtkApplication.java:263)
        ... 1 more
~
❮ bwrap --dev-bind / / --tmpfs /home /nix/store/f4p65a7b9zpfdx9v41x0abxzgfnnvg25-pdfsam-basic-5.4.0/bin/pdfsam-basic
INFO 18:20:10.442 org.pdfsam.gui.PdfsamApp.init [JavaFX-Launcher] Starting...
Sep 28, 2025 6:20:10 PM java.util.prefs.FileSystemPreferences$1 run
INFO: Created user preferences directory.
INFO 18:20:10.715 org.sejda.core.context.DefaultSejdaConfiguration.<init> [JavaFX Application Thread] Configuring Sejda 5.1.13
Exception in Application start method
INFO 18:20:11.029 org.pdfsam.gui.PdfsamApp.stop [JavaFX Application Thread] Closing PDFsam...
ERROR 18:20:11.049 org.pdfsam.gui.UncaughtExceptionLogger.uncaughtException [main] Unexpected error: java.lang.RuntimeException: Exception in Application start method
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:893)
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
        at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.lang.NoSuchMethodError: 'javafx.application.Platform$Preferences javafx.application.Platform.getPreferences()'
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.theme.Themes.defaultTheme(Themes.java:66)
        at java.base/java.util.Optional.orElseGet(Optional.java:364)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.theme.Themes.getOrDefault(Themes.java:50)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.initTheme(PdfsamApp.java:185)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.initScene(PdfsamApp.java:174)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.start(PdfsamApp.java:117)
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication1$9(LauncherImpl.java:839)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runAndWait$12(PlatformImpl.java:483)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$10(PlatformImpl.java:456)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$11(PlatformImpl.java:455)
        at javafx.graphics/com.sun.glass.ui.InvokeLaterDispatcher$Future.run(InvokeLaterDispatcher.java:95)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication._runLoop(Native Method)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication.lambda$runLoop$10(GtkApplication.java:263)
        ... 1 morejava.lang.RuntimeException: Exception in Application start method
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:893)
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
        at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.lang.NoSuchMethodError: 'javafx.application.Platform$Preferences javafx.application.Platform.getPreferences()'
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.theme.Themes.defaultTheme(Themes.java:66)
        at java.base/java.util.Optional.orElseGet(Optional.java:364)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.theme.Themes.getOrDefault(Themes.java:50)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.initTheme(PdfsamApp.java:185)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.initScene(PdfsamApp.java:174)
        at org.pdfsam.gui@5.4.0/org.pdfsam.gui.PdfsamApp.start(PdfsamApp.java:117)
        at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication1$9(LauncherImpl.java:839)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runAndWait$12(PlatformImpl.java:483)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$10(PlatformImpl.java:456)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$11(PlatformImpl.java:455)
        at javafx.graphics/com.sun.glass.ui.InvokeLaterDispatcher$Future.run(InvokeLaterDispatcher.java:95)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication._runLoop(Native Method)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication.lambda$runLoop$10(GtkApplication.java:263)
        ... 1 more
```
