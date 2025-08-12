From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tutanota-desktop: 277.250414.1 -> 301.250806.1, adopt by s0ssh
Date: Tue, 12 Aug 2025 15:38:10 +0000
Message-ID: <432112.c3179896582@nixpkgs.nixlore.dev>
In-Reply-To: <432112@nixpkgs.nixlore.dev>
References: <432112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432112#issuecomment-3179896582
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The tutanote .desktop file doesn't work, it doesn't launch for me for some reason, have to launch it via terminal to actually get to the app.
> 
> This has been an issue previously, and was not introduced by my contribution. Also forgive the newbie question, but if my goal is to backport this more recent package version onto the stable 25.05 channel, how would I go about doing that properly?

rebase to master 
I add the flag to backport this to stable
PR gets merged
New PR gets automatically created for a backport to 25.05
