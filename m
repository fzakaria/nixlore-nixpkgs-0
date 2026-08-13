From: "tb148" <tb148@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen: oxygen-demo5 crashes
Date: Thu, 13 Aug 2026 15:49:40 +0000
Message-ID: <552327.c5282794589@nixpkgs.nixlore.dev>
In-Reply-To: <552327@nixpkgs.nixlore.dev>
References: <552327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552327#issuecomment-5282794589
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
           PID: 168605 (.qt5ct-wrapped)
           TID: 168605 (.qt5ct-wrapped)
           UID: 1000 (tb148)
           GID: 100 (users)
        Signal: 11 (SEGV) si_code: SEGV_MAPERR
     Timestamp: Thu 2026-08-13 23:48:35 CST (33s ago)
  Command Line: qt5ct
    Executable: /nix/store/x2f1cpjv7c3alsqck7gkjl3631g20kwl-qt5ct-1.9/bin/.qt5ct-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/kitty-168523-0.scope
          Unit: user@1000.service
     User Unit: kitty-168523-0.scope
         Slice: user-1000.slice
     Owner UID: 1000 (tb148)
       Boot ID: 4d9d35686394478ba0539336afcae96d
    Machine ID: 1aaab3ca16f7432fa2159cd19a1cee0e
      Hostname: nixosion
       Storage: /var/lib/systemd/coredump/core.\x2eqt5ct-wrapped.1000.4d9d35686394478ba0539336afcae96d.168605.1786636115000000.zst (present)
  Size on Disk: 2.8M
       Message: Process 168605 (.qt5ct-wrapped) of user 1000 dumped core.
                
                Module libqt5ct-style.so without build-id.
                Module libqt5ct.so without build-id.
                Module libcomposeplatforminputcontextplugin.so without build-id.
                Module libexpat.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libQt5DBus.so.5 without build-id.
                Module libQt5WaylandClient.so.5 without build-id.
                Module libqwayland-generic.so without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libxcb.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libX11.so.6 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libicudata.so.78 without build-id.
                Module libicuuc.so.78 without build-id.
                Module libicui18n.so.78 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libGL.so.1 without build-id.
                Module libQt5Core.so.5 without build-id.
                Module libQt5Concurrent.so.5 without build-id.
                Module libQt5Gui.so.5 without build-id.
                Module libQt5Widgets.so.5 without build-id.
                Module libqt5ct-common.so.1 without build-id.
                Module .qt5ct-wrapped without build-id.
                Stack trace of thread 168605:
                #0  0x00007b9b8f2e027e __tzfile_read (libc.so.6 + 0xe027e)
                #1  0x00007b9b8f2dfd51 tzset_internal (libc.so.6 + 0xdfd51)
                #2  0x00007b9b8f2dfee3 tzset (libc.so.6 + 0xdfee3)
                #3  0x00007b9b8f2deb75 mktime (libc.so.6 + 0xdeb75)
                #4  0x00007b9b8fadf9c5 _Z7qMkTimeP2tm (libQt5Core.so.5 + 0xdf9c5)
                #5  0x00007b9b8fbd43e6 _ZL9qt_mktimeP5QDateP5QTimePN16QDateTimePrivate14DaylightStatusEP7QStringPb (libQt5Core.so.5 + 0x1d43e6)
                #6  0x00007b9b8fbd46bc _ZL22localMSecsToEpochMSecsxPN16QDateTimePrivate14DaylightStatusEP5QDateP5QTimeP7QString (libQt5Core.so.5 + 0x1d46bc)
                #7  0x00007b9b8fbd4bf8 _ZL15refreshDateTimeRN9QDateTime4DataE (libQt5Core.so.5 + 0x1d4bf8)
                #8  0x00007b9b8fbd5160 _ZL11setDateTimeRN9QDateTime4DataE5QDate5QTime (libQt5Core.so.5 + 0x1d5160)
                #9  0x00007b9b8fbd7747 _ZN9QDateTime18setMSecsSinceEpochEx (libQt5Core.so.5 + 0x1d7747)
                #10 0x00007b9b8fbd9845 _ZN9QDateTime19fromMSecsSinceEpochExN2Qt8TimeSpecEi (libQt5Core.so.5 + 0x1d9845)
                #11 0x00007b9b8fbd9f52 _ZN9QDateTime19fromMSecsSinceEpochEx (libQt5Core.so.5 + 0x1d9f52)
                #12 0x00007b9b8fc24733 _ZNK9QFileInfo8fileTimeEN11QFileDevice8FileTimeE (libQt5Core.so.5 + 0x224733)
                #13 0x00007b9b8fc248d3 _ZNK9QFileInfo12lastModifiedEv (libQt5Core.so.5 + 0x2248d3)
                #14 0x00007b9b8fc826a3 _ZN24QConfFileSettingsPrivate12syncConfFileEP9QConfFile (libQt5Core.so.5 + 0x2826a3)
                #15 0x00007b9b8fc827f7 _ZN24QConfFileSettingsPrivate4syncEv (libQt5Core.so.5 + 0x2827f7)
                #16 0x00007b9b8fc83ae8 _ZN9QSettingsC2ERK7QStringNS_6FormatEP7QObject (libQt5Core.so.5 + 0x283ae8)
                #17 0x00007b9b8e99b8a0 _ZN15Qt5CTProxyStyle14reloadSettingsEv (libqt5ct-style.so + 0x38a0)
                #18 0x00007b9b8e99bdea _ZN15Qt5CTProxyStyleC2Ev (libqt5ct-style.so + 0x3dea)
                #19 0x00007b9b8e99b521 _ZN16Qt5CTStylePlugin6createERK7QString (libqt5ct-style.so + 0x3521)
                #20 0x00007b9b909ebb1f _ZN13QStyleFactory6createERK7QString (libQt5Widgets.so.5 + 0x1ebb1f)
                #21 0x00007b9b90a1248b _ZNK18QProxyStylePrivate15ensureBaseStyleEv (libQt5Widgets.so.5 + 0x21248b)
                #22 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #23 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #24 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #25 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #26 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #27 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #28 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #29 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #30 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #31 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #32 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #33 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #34 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #35 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #36 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #37 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #38 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #39 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #40 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #41 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #42 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #43 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #44 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #45 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #46 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #47 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #48 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #49 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #50 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #51 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #52 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #53 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #54 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #55 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #56 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #57 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #58 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #59 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #60 0x00007b9b8fd0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #61 0x00007b9b8fd45ac2 _ZN14QObjectPrivate16setParent_helperEP7QObject (libQt5Core.so.5 + 0x345ac2)
                #62 0x00007b9b90a13186 _ZN11QProxyStyle5eventEP6QEvent (libQt5Widgets.so.5 + 0x213186)
                #63 0x00007b9b90972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                
                Stack trace of thread 168608:
                #0  0x00007b9b8f2a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007b9b8f29910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007b9b8f299184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x00007b9b8f3161ce __poll (libc.so.6 + 0x1161ce)
                #4  0x00007b9b7e52bc59 _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7ec59)
                #5  0x00007b9b8faec6fe _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xec6fe)
                #6  0x00007b9b8f29ce53 start_thread (libc.so.6 + 0x9ce53)
                #7  0x00007b9b8f32407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 168606:
                #0  0x00007b9b8f2a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007b9b8f29910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007b9b8f299184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x00007b9b8f316776 ppoll (libc.so.6 + 0x116776)
                #4  0x00007b9b8c9042c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                #5  0x00007b9b8c904a9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                #6  0x00007b9b8fd6a463 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36a463)
                #7  0x00007b9b8fd098ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3098ab)
                #8  0x00007b9b8faeb22e _ZN7QThread4execEv (libQt5Core.so.5 + 0xeb22e)
                #9  0x00007b9b8c53c7e3 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x197e3)
                #10 0x00007b9b8faec6fe _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xec6fe)
                #11 0x00007b9b8f29ce53 start_thread (libc.so.6 + 0x9ce53)
                #12 0x00007b9b8f32407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 168607:
                #0  0x00007b9b8f2a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007b9b8f29910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007b9b8f29988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                #3  0x00007b9b8f29c2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                #4  0x00007b9b8faf2bfc _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xf2bfc)
                #5  0x00007b9b7e52bc06 _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7ec06)
                #6  0x00007b9b8faec6fe _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xec6fe)
                #7  0x00007b9b8f29ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007b9b8f32407c __clone3 (libc.so.6 + 0x12407c)
                ELF object binary architecture: AMD x86-64
```
