From: "VincentRavera" <VincentRavera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Fri, 11 Dec 2026 08:02:05 +0000
Message-ID: <597629.c7614054149@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7614054149
X-GitHub-Login: VincentRavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211080205.L5vqWTZjJmojjHG7Zo19LkP6N0fJpLKr3GuVX1Cbxv8@z>

#

> > Wonder what can cause this, and why it not a issue every body has.
> 
> Since [#507588](https://github.com/NixOS/nixpkgs/pull/507588) all user services with changed configuration get restarted including the desktop session. This is a fatal flaw. I don't understand why no one catched it in unstable or beta. They might just be used to having an unstable system. It needs to be fixed per desktor or window manager and we have like 40 and there is no coordinated effort to bring them to the same quality standard, so most don't work well. I have tested many desktops and created issues and some issues i created in 2017 are still open, ever security related ones.
> 
> [@VincentRavera](https://github.com/VincentRavera) which desktop do you use?

I was using GNOME.

(still I don't get how `restarting a systemd service (desktop)` and `/boot beeing borked so much that grub cannot launch` are linked but if we are the only 2 souls to have the issue i can live with that)

In my case I did not have any services failed during upgrade, just a borked /boot.
Maybe we had 2 different issues with same consequence/fix ?
(and i forgot to backup the failed boot for comparison, darn)
