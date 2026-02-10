From: "xfzv" <xfzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.qt6ct: KDE theming support missing
Date: Tue, 10 Feb 2026 21:00:05 +0000
Message-ID: <489021.c3880681849@nixpkgs.nixlore.dev>
In-Reply-To: <489021@nixpkgs.nixlore.dev>
References: <489021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489021#issuecomment-3880681849
X-GitHub-Login: xfzv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where did you get that patch from? 

From [`qt6ct-kde`](https://aur.archlinux.org/packages/qt6ct-kde) AUR package.

I was using the package on my Arch Linux install because I was having the same issue with [regular `qt6ct`](https://archlinux.org/packages/extra/x86_64/qt6ct/) from official Arch repos.

I had to add the patch on my Gentoo install as well with [`gui-apps/qt6ct::gentoo`](https://packages.gentoo.org/packages/gui-apps/qt6ct) so it seems that the patch is actually needed to fix KDE related stuff on TWMs.

> The comment from the upstream maintainer implied that KDE theming support was built in, so I am a little confused about this.

> The patch is seem to be based on https://www.opencode.net/trialuser/qt6ct/-/merge_requests/9 (by the author of the linked comment).

> As for the comment, it was made by the maintainer of the fork, not upstream. If I understood correctly, they pointed out that using their fork while not using their added patches for KDE theming support didn't make much sense.

You're right, my bad. I thought that ilya-fedin was upstream maintainer after reading mentioned comment.
