From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] orca-slicer, wxGTK31: remove dependency on libsoup2
Date: Mon, 04 Aug 2025 09:38:11 +0000
Message-ID: <430171.c3149834917@nixpkgs.nixlore.dev>
In-Reply-To: <430171@nixpkgs.nixlore.dev>
References: <430171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430171#issuecomment-3149834917
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @liberodark , @taciturnaxolotl I managed to cherry-pick the webkitgtk 4.1 support onto nixpkgs' `wxGTK31` package, which seems to resolve the issue with the locales, since that was fixed in wxwidgets between 3.1.5 (orca's fork) and 3.1.7 (nixpkg's version).
> 
> Tested by launching with system locale set to `en_US.UTF-8` and `app.language` = `en` in `~/.config/OrcaSlicer/OrcaSlicer.conf` without any errors, so we should be good to go! 😄

Hi,
Im on `en_US.UTF-8` on my computer.
On my side it's still ok even with this problem of en_GB.
The most important is to remove libsoup2.

Best Regards
