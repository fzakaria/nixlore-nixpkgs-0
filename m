From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 28 Jan 2026 12:51:35 +0000
Message-ID: <483099.c3811135565@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3811135565
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@locnide Thanks for testing!
- In my local tests (nixos 25.11, sway) I can see the right-click menus just fine...
- The log message `Missing chrome or resource URL: chrome://zotero/skin/16/white/loading.svg` was already present on zotero 7.0.30, so it should be harmless
- The missing libpci error messages are in my local tests as well. They seem harmless, as Zotero then works with software rendering(?). But I look into providing what's needed, probably similar to Firefox wrapper
