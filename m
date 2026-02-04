From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Wed, 04 Feb 2026 01:07:52 +0000
Message-ID: <464965.c3844665597@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3844665597
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, on my end `selfservice` fails with:

```
$ selfservice

(selfservice:36041): Gtk-CRITICAL **: 20:01:38.921: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed

(selfservice:36041): Gtk-CRITICAL **: 20:01:38.922: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed

(PrimaryAuthManager:36147): Gdk-CRITICAL **: 20:01:39.397: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed

(PrimaryAuthManager:36209): Gdk-CRITICAL **: 20:01:49.844: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed

(PrimaryAuthManager:36264): Gdk-CRITICAL **: 20:02:00.289: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed

(selfservice:36041): Gdk-CRITICAL **: 20:02:10.030: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed

(PrimaryAuthManager:36426): Gdk-CRITICAL **: 20:02:57.304: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed

(PrimaryAuthManager:36489): Gdk-CRITICAL **: 20:03:07.681: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed

(PrimaryAuthManager:36547): Gdk-CRITICAL **: 20:03:18.122: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed

(selfservice:36041): Gdk-CRITICAL **: 20:03:27.888: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed
Segmentation fault         (core dumped) selfservice
```

with two instances of a dialog which says:

```
Error in connection:
An unexpected error occurred. The AuthManager log or trace files may contain information about the error.
```

The logs don't seem to have anything useful unfortunately.

`wfica` works thankfully.
