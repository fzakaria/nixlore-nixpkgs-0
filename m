From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysboard: init at 9.9.9-unstable-2025-10-23
Date: Thu, 09 Apr 2026 03:23:25 +0000
Message-ID: <505159.r4079505075@nixpkgs.nixlore.dev>
In-Reply-To: <505159@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159#pullrequestreview-4079505075
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It does not seem launch on my machine but crashes with segfault. The only errors I see are:

```
(process:155929): Gdk-CRITICAL **: 20:19:20.544: gdk_wayland_seat_get_wl_seat: assertion 'GDK_IS_WAYLAND_SEAT (seat)' failed

(process:155929): Gdk-CRITICAL **: 20:19:20.544: gdk_wayland_display_get_wl_display: assertion 'GDK_IS_WAYLAND_DISPLAY (display)' failed
```

Does it not work on X11 maybe? Anyway the diff looks good, and the package builds, so I approve.

Reviewed-by: UlyssesZh <UlyssesZh@users.noreply.github.com>
