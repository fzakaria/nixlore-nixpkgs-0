From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] treewide: drop Qt5 versions of Plasma, Gear, Deepin, Maui, friends
Date: Fri, 19 Sep 2025 06:01:29 +0000
Message-ID: <430298.c3310714288@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298#issuecomment-3310714288
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deepin is also de-facto dying on NixOS 25.05 right now:

Some development libraries in deepin use Qt private APIs, and even a minor update to Qt 6.9.2 could break compatibility; 
Arch Linux already has a patched fix：https://gitlab.archlinux.org/archlinux/packaging/packages/deepin-qt6integration/-/blob/main/qt-6.9.2.patch?ref_type=heads
However, I wonder whether continuing to maintain dde  on NixOS 25.05 still makes sense.
