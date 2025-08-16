From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: SIGTRAP crash upon opening files (including 'new document')
Date: Sat, 16 Aug 2025 05:55:27 +0000
Message-ID: <429486.c3193418096@nixpkgs.nixlore.dev>
In-Reply-To: <429486@nixpkgs.nixlore.dev>
References: <429486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429486#issuecomment-3193418096
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved it after some more hours of trying and debugging: A corrupted svg was in my `.local/share/recently-used.xbel`, which made inkscape crash because it looks at these files when loading its "Open recently used" menu. What a nightmare. Thanks for everyone checking in.
It's thus an inkscape bug and independent of nixpkgs
