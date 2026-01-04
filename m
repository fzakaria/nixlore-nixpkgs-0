From: "nemith" <nemith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsda-launcher: add wrapGAppsHook to fix portal issues
Date: Sun, 04 Jan 2026 05:02:46 +0000
Message-ID: <476769.c3707664905@nixpkgs.nixlore.dev>
In-Reply-To: <476769@nixpkgs.nixlore.dev>
References: <476769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476769#issuecomment-3707664905
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This didn't seem to change.

```
❯ nix run github:NixOS/nixpkgs/pull/476769/head#dsda-launcher
qt.core.qmetaobject.connectslotsbyname: QMetaObject::connectSlotsByName: No matching signal for on_launchGame_pushButton_clicked(bool,QString)

(dsda-launcher:67613): GLib-GIO-ERROR **: 22:00:49.798: Settings schema 'org.gtk.Settings.FileChooser' is not installed
fish: Job 1, 'nix run github:NixOS/nixpkgs/pu…' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
