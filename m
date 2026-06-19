From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: faugus-launcher: winetricks launched through the program won't start
Date: Fri, 19 Jun 2026 12:45:03 +0000
Message-ID: <514470.c4751667336@nixpkgs.nixlore.dev>
In-Reply-To: <514470@nixpkgs.nixlore.dev>
References: <514470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514470#issuecomment-4751667336
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me know if this issue is still happening with the updated version of faugus-launcher.

Ok, I', on Faugus Launcher 1.20.4 right now and it seems like:
1) It still wasn't working for one earlier prefix, its banner was grayed out too, I deleted it before testing further before reading your reply but iirc it was set to UMU-Proton Latest
2) Setting default prefix to `GE-Proton Latest` and truing to run Winetricks does not work
3) Setting default prefix to `Proton-CachyOS Latest (default)` downloaded that Proton version and then actually did launch Winetricks succesfully, so there is definitely some progress happening
4) Setting default prefix to `Proton-EM Latest` also downloaded and extracted Proton-EM, but then failed to start winetricks

Seem really odd and inconsistent, which is a shame. Anything specific you want me to do to test further, or should I just wait for the most recent PR to be merged and then see if that new version fixes it?

Also, just realized, I manage most of my stuff via home-manager, which includes faugus-launcher package being enabled for my user, however Steam is enabled system-wide, since that's necessary for iirc gamescope and/or gamemoderun, and I'm adding GE-Proton binary (currently 9-10) from nixpkgs to Steam there, which gets detected by Faugus-Launcher it seems. Trying to run winetricks using that version also doesn't seem to work, I wonder if my setup has anything to do with it, but I did double check just now and `Proton-CachyOS Latest (default)` reliably runs winetricks every time right now, so I guess I'll just stick to that one for the time being.
