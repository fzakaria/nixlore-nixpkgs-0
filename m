From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crash when exporting: Error std::bad_alloc sending event 3 to object file
Date: Mon, 26 Jan 2026 16:59:38 +0000
Message-ID: <483990.c3800649178@nixpkgs.nixlore.dev>
In-Reply-To: <483990@nixpkgs.nixlore.dev>
References: <483990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483990#issuecomment-3800649178
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that stack trace is good enough to post. […]

Ok thanks, I'll see with upstream if it is good enough.

So I also tried your `krita6` package in the PR: it does work, but it is really weird:
1. it still takes quite some time to load the file manager (maybe 5 seconds?), and after it still takes a few seconds to open the file
2. after I tried to restart krita (qt5): this time I managed to access the file manager (why??), but export still crashed after. I now, it seems that sometimes it crashed before showing the file manager, and sometimes it crashes after. I also re-tried to open a file: it does work, but takes like 20 seconds to open a simple image!!

> If you type bt in coredumpctl you can at least get demangled stacktrace

What do you mean? I just type `coredumpctl dump XX` and I can't interact with it.
