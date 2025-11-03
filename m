From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: cant add drive
Date: Mon, 03 Nov 2025 15:10:39 +0000
Message-ID: <458086.c3481037788@nixpkgs.nixlore.dev>
In-Reply-To: <458086@nixpkgs.nixlore.dev>
References: <458086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458086#issuecomment-3481037788
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-desktop-portal:
```bash
Nov 03 13:01:38 Yon systemd[6681]: Starting Portal service...
Nov 03 13:01:38 Yon .xdg-desktop-po[6918]: Choosing gtk.portal for org.freedesktop.impl.portal.Lockdown as a last-resort fallback
Nov 03 13:01:41 Yon systemd[6681]: Started Portal service.
Nov 03 13:02:55 Yon .xdg-desktop-po[6918]: Realtime error: Could not get pidns for pid 10519: pidns required but no pidfd provided
Nov 03 13:02:55 Yon .xdg-desktop-po[6918]: Realtime error: Could not get pidns for pid 10519: pidns required but no pidfd provided
```
But is running

plasma-xdg-desktop-portal-kde:
```bash
Nov 03 13:01:41 Yon systemd[6681]: Starting Xdg Desktop Portal For KDE...
Nov 03 13:01:41 Yon systemd[6681]: Started Xdg Desktop Portal For KDE.
Nov 03 13:04:59 Yon xdg-desktop-portal-kde[7467]: CreateSession called with parameters:
Nov 03 13:04:59 Yon xdg-desktop-portal-kde[7467]:     handle:  "/org/freedesktop/portal/desktop/request/1_89/F2E03CD78BEB4E2EDBC34101F2AD27C8"
Nov 03 13:04:59 Yon xdg-desktop-portal-kde[7467]:     session_handle:  "/org/freedesktop/portal/desktop/session/1_89/chromium_global_shortcuts"
Nov 03 13:04:59 Yon xdg-desktop-portal-kde[7467]:     app_id:  "com.brave.Browser"
Nov 03 13:04:59 Yon xdg-desktop-portal-kde[7467]:     options:  QMap(("handle_token", QVariant(QString, "F2E03CD78BEB4E2EDBC34101F2AD27C8"))("session_handle_token", QVariant(QString, "chromium_global_>
Nov 03 13:04:59 Yon xdg-desktop-portal-kde[7467]: ListShortcuts called with parameters:
Nov 03 13:04:59 Yon xdg-desktop-portal-kde[7467]:     handle:  "/org/freedesktop/portal/desktop/request/1_89/E769677392C9CF2FF064ACBAAFB6BAD7"
Nov 03 13:04:59 Yon xdg-desktop-portal-kde[7467]:     session_handle:  "/org/freedesktop/portal/desktop/session/1_89/chromium_global_shortcuts"
```
is running as well
