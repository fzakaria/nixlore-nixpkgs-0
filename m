From: "cktiel" <cktiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librepods: Crashes when opening the QT panel
Date: Tue, 24 Nov 2026 15:36:39 +0000
Message-ID: <592302.c7136316817@nixpkgs.nixlore.dev>
In-Reply-To: <592302@nixpkgs.nixlore.dev>
References: <592302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592302#issuecomment-7136316817
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you see if this issue persists on the linuxPackages_testing kernel?
I tested this and it works completely fine for me. I'm on `7.4.0-rc3 #1-NixOS SMP PREEMPT_DYNAMIC @315532800`. I did manage to successfully click `Open` and `Settings`.
```
[nix-shell:~]$ librepods
qt.bluetooth.bluez: Missing CAP_NET_ADMIN permission. Cannot determine whether a found address is of random or public type.
librepods:  Initializing LibrePods 
librepods:  PulseAudio controller initialized 
librepods:  Set ear detection behavior to:  MediaController::PauseWhenBothRemoved 
librepods:  AirPodsTrayApp initialized 
librepods:  Noise control mode is already set to:  2 
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'me.kavishdevar.librepods'")
qt.qpa.wayland.textinput: virtual void QtWaylandClient::QWaylandTextInputv3::disableSurface(wl_surface*) Trying to disable 0x5b292dada450 but 0x0 is focused
```
