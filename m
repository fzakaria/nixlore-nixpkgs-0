From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crash when exporting: Error std::bad_alloc sending event 3 to object file
Date: Mon, 26 Jan 2026 13:23:56 +0000
Message-ID: <483990.c3799589864@nixpkgs.nixlore.dev>
In-Reply-To: <483990@nixpkgs.nixlore.dev>
References: <483990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483990#issuecomment-3799589864
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your quick answer.

> Is your system actually running out of memory?

No, I have plenty of memory: 15Go free out of 32Go + 32Go of (untouched) swap.

> Did you change any krita settings? If yes, please test with default settings

Not that I know. I even tried to `rm .config/krita*` without luck.

> What happen if you try to export a file that has smaller canvas?

Same crash.

Actually, I can't even open a file. Basically anything that should show me a file dialog crashes… So I'm wondering if the issue could come from some bad GTK wrapper…

> All those "NOT COOL" error might indicate that there something wrong in your config and resource folder (~/.config/krita, ~/.local/share/krita, etc)

I tried to run:
```
$ rm .config/krita* 
$ rm .local/share/krita* -rf   
```
Still no luck.
