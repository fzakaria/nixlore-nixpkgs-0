From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linssid: 2.7 -> 3.6
Date: Sat, 17 Jan 2026 13:54:17 +0000
Message-ID: <480533.c3763796403@nixpkgs.nixlore.dev>
In-Reply-To: <480533@nixpkgs.nixlore.dev>
References: <480533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480533#issuecomment-3763796403
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for this PR! (I actually tried to upgrade to this version in 2022 but gave up.)

The update doesn't work for me. When I run `linssid` it says to use `linssid-pkexec`, and when I run that, this happens:

```
$ ./result/bin/linssid-pkexec 
qt.qpa.xcb: could not connect to display 
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

./result/bin/linssid-pkexec: line 2: 2930043 Aborted                    (core dumped) pkexec "/nix/store/qk1dba9n7bk9n02g8r8xrsqzqzq8r6z9-linssid-3.6/sbin/linssid" "$@"
```

This is on NixOS 25.11 with GNOME.
