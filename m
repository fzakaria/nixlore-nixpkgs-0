From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Sat, 25 Apr 2026 16:58:34 +0000
Message-ID: <505715.c4320118633@nixpkgs.nixlore.dev>
In-Reply-To: <505715@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#issuecomment-4320118633
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I click "About AltTab" in the menu bar item it crashes for me:

```
[Optional("Exiting after receiving signal"), Optional(5)]
0   AltTab                              0x0000000104611624 $s6AltTab15printStackTraceyyF + 52
1   AltTab                              0x00000001046114c0 $s6AltTabys5Int32VXEfU_yACcfU_ + 244
2   AltTab                              0x00000001046114d8 $s6AltTabySo11NSExceptionCcfU0_ + 0
3   libsystem_platform.dylib            0x0000000180f016a4 _sigtramp + 56
4   AltTab                              0x000000010453e8f4 $s6AltTab015AcknowledgmentsB0C12makeTextView33_7691C5EB22AC1A7D1D0A732B3837854DLLySo06NSTextF0CSS_12CoreGraphics7CGFloatVtFZTf4nnd_n + 1304
5   AltTab                              0x000000010453e9a0 $s6AltTab015AcknowledgmentsB0C15makeContentView11columnWidth9shouldFit17verticallyStackedSo6NSViewC12CoreGraphics7CGFloatV_S2btFZTf4nnnd_n + 112
6   AltTab                              0x0000000104567dd0 $s6AltTab11AboutWindowC9setupView33_78A53FFC2A8276E7CE12C8D41D98782ELLyyF + 668
7   AltTab                              0x00000001045677d8 $s6AltTab11AboutWindowCACycfc + 96
8   AltTab                              0x0000000104567868 $s6AltTab11AboutWindowCACycfcTo + 20
9   AltTab                              0x000000010458bf20 $s6AltTab3AppC17showFeedbackPanelyyFZToTm + 76
10  AppKit                              0x0000000185070fb0 -[NSApplication(NSResponder) sendAction:to:from:] + 560
11  AppKit                              0x0000000185139290 -[NSMenuItem _corePerformAction] + 372
12  AppKit                              0x000000018589c618 _NSMenuPerformActionWithHighlighting + 152
13  AppKit                              0x0000000185170aec -[NSMenu performActionForItemAtIndex:] + 200
14  AppKit                              0x0000000185170a0c -[NSMenu _internalPerformActionForItemAtIndex:] + 76
15  AppKit                              0x0000000185892058 +[NSCocoaMenuImpl _performActionForMenuItem:] + 176
16  AppKit                              0x0000000185691bd0 -[NSMenuTrackingSession _performPostTrackingDismissalActions] + 284
17  AppKit                              0x00000001856918dc -[NSMenuTrackingSession startRunningMenuEventLoop:] + 1532
18  AppKit                              0x000000018569126c -[NSMenuTrackingSession startMonitoringEvents:] + 284
19  AppKit                              0x0000000185d003e0 -[NSContextMenuTrackingSession startMonitoringEvents:] + 144
20  AppKit                              0x0000000185645874 +[NSContextMenuImpl presentPopup:fromView:withContext:animated:] + 1044
21  AppKit                              0x000000018589ddcc _NSPopUpMenu + 2124
22  AppKit                              0x000000018589d4ac -[NSCocoaMenuImpl popUpMenu:atLocation:width:view:selectedItemIndexProvider:font:positioningRect:flags:options:] + 432
23  AppKit                              0x000000018589d2d4 -[NSCocoaMenuImpl popUpMenu:atLocation:width:forView:withSelectedItem:withFont:withFlags:withOptions:] + 96
24  AppKit                              0x0000000185860e20 +[NSStatusBarButtonCell popUpStatusBarMenu:ofItem:ofBar:inRect:ofView:withEvent:] + 320
25  AltTab                              0x00000001044f3970 $s6AltTab7MenubarC17statusItemOnClickyyFZTf4d_n + 180
26  AppKit                              0x0000000185070fb0 -[NSApplication(NSResponder) sendAction:to:from:] + 560
27  AppKit                              0x0000000185070d50 -[NSControl sendAction:to:] + 72
28  AppKit                              0x00000001857592c0 __NSControlTrackMouse_block_invoke + 40
29  AppKit                              0x000000018506dd20 NSControlTrackMouse + 656
30  AppKit                              0x000000018506da64 -[NSCell trackMouse:inRect:ofView:untilMouseUp:] + 144
31  AppKit                              0x000000018506d8dc -[NSButtonCell trackMouse:inRect:ofView:untilMouseUp:] + 580
32  AppKit                              0x00000001858602bc -[NSStatusBarButtonCell trackMouse:inRect:ofView:untilMouseUp:] + 336
33  AppKit                              0x000000018506cd88 -[NSControl mouseDown:] + 492
34  AppKit                              0x000000018506bbe4 -[NSWindow(NSEventRouting) _handleMouseDownEvent:isDelayedEvent:] + 3664
35  AppKit                              0x0000000184ff7c54 -[NSWindow(NSEventRouting) _reallySendEvent:isDelayedEvent:] + 492
36  AppKit                              0x0000000184ff78a0 -[NSWindow(NSEventRouting) sendEvent:] + 288
37  AppKit                              0x00000001858633ec -[NSStatusBarWindow sendEvent:] + 688
38  AppKit                              0x000000018586f34c -[NSApplication(NSEventRouting) sendEvent:] + 1504
39  AppKit                              0x000000018546e42c -[NSApplication _handleEvent:] + 60
40  AppKit                              0x0000000184ec4c0c -[NSApplication run] + 520
41  AltTab                              0x00000001046113b4 main + 136
42  dyld                                0x0000000180b26b98 start + 6076
```
