From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: 1.9.7.3 -> 1.9.9.0
Date: Sat, 28 Nov 2026 07:10:50 +0000
Message-ID: <572437.c7235767862@nixpkgs.nixlore.dev>
In-Reply-To: <572437@nixpkgs.nixlore.dev>
References: <572437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572437#issuecomment-7235767862
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can force xwayland via:
```
QT_QPA_PLATFORM=xcb  magicq
```
You're right that hyprland vs niri seems specific, but both implement the wayland protocols themselves so it is possible that magicq ist using the apis in weird ways, causing the issue
