From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Sat, 14 Feb 2026 16:53:20 +0000
Message-ID: <476425.c3902167797@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3902167797
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems to work for me. Suspend/resume is very much dodgy unless I disable the modem. I think this might be a kernel level issue though, not a modemmanager issue.
> 
> @brianmay what DE are you using? I had the same problem with GNOME and COSMIC (I had to disable the modem manager service before suspending to prevent an immediate resume).
> 
> I recently switched to KDE Plasma, and it seems like the suspend/resume functionality works correctly now. I haven't tested it thoroughly, so maybe my statement is wrong. Unless you are already a Plasma user, would you mind giving it a go and letting me know if you experience the same?

I use GNOME and Wayfire. I have tried the same modem across two machines and the T480 is already well known to be a little bit funky with modems.

I could try bumping MM on the T480 and test the Fibocom since that's on my list
