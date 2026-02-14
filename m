From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Sat, 14 Feb 2026 16:27:28 +0000
Message-ID: <476425.c3902133046@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3902133046
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to work for me. Suspend/resume is very much dodgy unless I disable the modem. I think this might be a kernel level issue though, not a modemmanager issue.

@brianmay what DE are you using? I had the same problem with GNOME and COSMIC (I had to disable the modem manager service before suspending to prevent an immediate resume).

I recently switched to KDE Plasma, and it seems like the suspend/resume functionality works correctly now. I haven't tested it thoroughly, so my statement might be wrong. Unless you are already a Plasma user, would you mind giving KDE Plasma a go and letting me know if suspend/resume also works for you?
