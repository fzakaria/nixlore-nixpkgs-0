From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] treewide: drop Qt5 versions of Plasma, Gear, Deepin, Maui, friends
Date: Thu, 14 Aug 2025 05:38:33 +0000
Message-ID: <430298.c3187006301@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298#issuecomment-3187006301
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some people might still be interested in DDE. I suggest keeping these packages, only removing the Calamares options and NixOS modules. Packages that depend on Plasma5 (probably just deepin-kwin) can also be removed for now.

If, before the 25.11 release, it’s confirmed that no one is maintaining them, I can clean up the outdated packages—mainly those in the `go-package` and `core` directories. Items like icon themes, terminals, text editors, which are not tightly coupled with the desktop environment, can be retained.
