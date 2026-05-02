From: "kossLAN" <kossLAN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Sat, 02 May 2026 19:21:56 +0000
Message-ID: <513691.c4364547252@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#issuecomment-4364547252
X-GitHub-Login: kossLAN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is, effectively, full removal of KF5. There should be no uses of KF5 outside of backwards compatibility affordances for Qt5 apps on Plasma and in the future Lomiri.

Right, and qtengine's Qt5 support is really just for backwards compatibility with Qt5 theming, I'm not against it in the long run but that is feature limiting for now. For example, KeepassXC is still Qt5 and I would like theming support not to break on it. However, if there isn't any affordance being granted for anything non-KDE I won't hold you up on this issue.
