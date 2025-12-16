From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Tray icon missing
Date: Tue, 16 Dec 2025 16:23:10 +0000
Message-ID: <449783.c3661372606@nixpkgs.nixlore.dev>
In-Reply-To: <449783@nixpkgs.nixlore.dev>
References: <449783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449783#issuecomment-3661372606
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does not fix it sadly. In `waybar` logs I see this:
```
waybar[3376]: [2025-12-16 16:04:25.862] [error] Item 'chrome_status_icon_1': No icon name or pixmap given.
```

It's the same error I saw initially when upstream changed the icons build process https://github.com/NixOS/nixpkgs/pull/445603#issuecomment-3333188975.
