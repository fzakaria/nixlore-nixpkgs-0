From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.11.4 -> 4.8.14.1
Date: Wed, 18 Feb 2026 13:41:56 +0000
Message-ID: <488067.c3920901663@nixpkgs.nixlore.dev>
In-Reply-To: <488067@nixpkgs.nixlore.dev>
References: <488067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488067#issuecomment-3920901663
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran nixpkgs-review again and for me the error doesn't show up.
```
[nix-shell:~/.cache/nixpkgs-review/pr-488067-1]$ ./results/amnezia-vpn-x86_64-linux/bin/AmneziaVPN
QSystemTrayIcon::setVisible: No Icon set
Updated website URL: "https://amnezia.org"
QDBusTrayIcon encountered a D-Bus error: QDBusError("org.freedesktop.DBus.Error.ServiceUnknown", "The name org.kde.StatusNotifierWatcher was not provided by any .service files")
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
Logger::setServiceLogsEnabled(): Service is not running
Started AmneziaVPN version 4.8.12.9 
NixOS 25.11 (Xantusia) (x86_64)
SSL backend: OpenSSL 3.6.0 1 Oct 2025
```
Maybe it's an aarch64 problem, but I don't know.
