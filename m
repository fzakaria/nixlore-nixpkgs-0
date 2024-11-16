From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java AWT TrayIcon doesn't work on GNOME: hard-coded `/usr/bin/gnome-shell` in UNIXTookit
Date: Sat, 16 Nov 2024 04:35:16 +0000
Message-ID: <356340.c2480395215@nixpkgs.nixlore.dev>
In-Reply-To: <356340@nixpkgs.nixlore.dev>
References: <356340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356340#issuecomment-2480395215
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confirmed this behavior exists.
> 
> Upstream code: https://github.com/openjdk/jdk/blob/d2e4b51133674381f2e220abc0e07704e5346b05/src/java.desktop/unix/classes/sun/awt/UNIXToolkit.java#L277
> 
> I suspect upstream might want this path to be configurable at runtime, but a fix in Nixpkgs would be a simple `subtituteInPlace` for the relevant file in `postPatch`.

Thanks for the link. I searched the upstream bug tracker just now, and found a related issue: https://bugs.openjdk.org/browse/JDK-8325914
