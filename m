From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Wed, 29 Apr 2026 08:15:58 +0000
Message-ID: <513984.c4341966223@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4341966223
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps the Krita version should be put on the 5.3 stable? I saw a thread on the Krita Artists forum where the main Krita devs were complaining about distros shipping 6.0 despite it being marked as unstable
> 
> [a thread where krita devs complain about distros shipping 6.0 instead of 5.3](https://krita-artists.org/t/arch-packaged-the-wrong-version-and-the-forums-are-getting-weird-about-it/177746/14)

I originally planned to package both krita 5 and krita 6 but it turned out nixpkgs planned to drop KDE framework 5 in the upcoming NixOS release (which krita 5 needs) so unfortunately we can't package krita5. BTW Qt 5 became upsupported in May 2025, and other KDE packages have already migrated to Qt 6, so that decision makes some sense
