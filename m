From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.21 -> 0.2.22
Date: Sun, 08 Feb 2026 16:38:23 +0000
Message-ID: <488167.c3867517829@nixpkgs.nixlore.dev>
In-Reply-To: <488167@nixpkgs.nixlore.dev>
References: <488167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488167#issuecomment-3867517829
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix run github:r-ryantm/nixpkgs/auto-update/libtoxcore#qtox -- --version
[16:37:58.950 UTC] (default) src/persistence/paths.cpp:93 : Debug: Auto portable mode: false
[16:37:58.950 UTC] (default) src/persistence/settings.cpp:122 : Debug: Loading settings from "~/.config/tox/qtox.ini"
[16:37:58.950 UTC] (default) src/persistence/settings.cpp:212 : Debug: System theme: Style::MainTheme::Dark
[16:37:58.967 UTC] (default) src/ipc.cpp:83 : Debug: Our global IPC ID is 2756056778504369990
[16:37:58.967 UTC] (default) src/platform/posixsignalnotifier.cpp:63 : Debug: Installing crash handler
[16:37:58.968 UTC] (default) src/widget/translator.cpp:46 : Debug: Loaded translation "en"
[16:37:58.968 UTC] (default) src/widget/translator.cpp:53 : Debug: System translation loaded "en"
qTox v1.18.3, git commit build without git (unstable)
[ UTC] (default) :0 : Warning: QThreadStorage: entry 8 destroyed before end of thread 0x5613c46d2520
[ UTC] (default) :0 : Warning: QThreadStorage: entry 7 destroyed before end of thread 0x5613c46d2520
[ UTC] (default) :0 : Warning: QThreadStorage: entry 3 destroyed before end of thread 0x5613c46d2520
[ UTC] (default) :0 : Warning: QThreadStorage: entry 2 destroyed before end of thread 0x5613c46d2520
```
