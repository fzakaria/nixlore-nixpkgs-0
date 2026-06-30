From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Tue, 30 Jun 2026 00:49:41 +0000
Message-ID: <513195.c4838877781@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4838877781
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/534163 is working for me (I wasn't getting any crashes, but the 3d preview was blank) but I an getting this log output:

```
[2026-06-30 10:35:19.638326] [0x00007631b6209b00] [warning] Wayland detected but wxWidgets has no EGL support (wxHAS_EGL is OFF). Forcing X11 backend.

...

### Close orca slicer ###

free(): invalid size
### It hangs here for about 10 seconds ###
Aborted                    (core dumped) orca-slicer
```

I can never get things to build from source on my machine, I need more ram so I can't test https://github.com/NixOS/nixpkgs/pull/536314 sorry
