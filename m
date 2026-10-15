From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2
Date: Thu, 15 Oct 2026 01:29:45 +0000
Message-ID: <573473.r5526935057@nixpkgs.nixlore.dev>
In-Reply-To: <573473@nixpkgs.nixlore.dev>
References: <573473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573473#pullrequestreview-5526935057
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Require additional fix to launch on `x86_64-linux` and `aarch64-darwin`

linux:
```
2026-10-18 14:22:30.828 SEVERE   com.jthemedetecor.GnomeThemeDetector                  Couldn't detect Linux OS theme
java.io.IOException: Cannot run program "gsettings": Exec failed, error: 2 (No such file or directory) 
        at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1112)
        at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1046)
        at java.base/java.lang.Runtime.exec(Runtime.java:605)
        at java.base/java.lang.Runtime.exec(Runtime.java:436)
        at java.base/java.lang.Runtime.exec(Runtime.java:321)
        at com.jthemedetector/com.jthemedetecor.GnomeThemeDetector.isDark(GnomeThemeDetector.java:57)
        at com.charlesproxy/com.charlesproxy.gui.utils.EKMc.yPDK(Unknown Source)
        at com.charlesproxy/com.charlesproxy.gui.SplashWindow.yPDK(Unknown Source)
        at com.charlesproxy/com.charlesproxy.gui.SplashWindow.<init>(Unknown Source)
        at com.charlesproxy/com.charlesproxy.gui.BtIx.run(Unknown Source)
        at java.desktop/java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:313)
        at java.desktop/java.awt.EventQueue.dispatchEventImpl(EventQueue.java:723)
        at java.desktop/java.awt.EventQueue.dispatchEvent(EventQueue.java:702)
        at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101)
        at java.desktop/java.awt.EventDispatchThread.run(EventDispatchThread.java:90)
Caused by: java.io.IOException: Exec failed, error: 2 (No such file or directory) 
        at java.base/java.lang.ProcessImpl.forkAndExec(Native Method)
        at java.base/java.lang.ProcessImpl.<init>(ProcessImpl.java:300)
        at java.base/java.lang.ProcessImpl.start(ProcessImpl.java:231)
        at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1078)
        ... 18 more
```
