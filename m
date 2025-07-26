From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: silently fails to launch, possibly related to audio/pipewire
Date: Sat, 26 Jul 2025 10:11:06 +0000
Message-ID: <428434.c3121587984@nixpkgs.nixlore.dev>
In-Reply-To: <428434@nixpkgs.nixlore.dev>
References: <428434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428434#issuecomment-3121587984
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce this in VirtualBox (tried with Xfce, Plasma5 and Plasma6, with NixOS 25.05 and unstable, in all cases with X11 and PulseAudio), but failed: Zoom shows its main window in all cases (with the notable exception of Plasma6, where the window won't show up, but zoom starts and shows the tray icon, so that's probably a different problem that I will have to investigate at another time).  So yes, it might be sway or pipewire causing this...

However, the line `Cannot mix incompatible Qt library (5.15.17) with this library (5.15.18)` looks suspicious.  I didn't see that in all my tests, so that *might* also point to the cause.
