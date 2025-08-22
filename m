From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent-enhanced & qbittorrent: cannot launch
Date: Fri, 22 Aug 2025 22:03:11 +0000
Message-ID: <430307.c3215797230@nixpkgs.nixlore.dev>
In-Reply-To: <430307@nixpkgs.nixlore.dev>
References: <430307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430307#issuecomment-3215797230
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no dependency of qbittorrent on typesense, so definitely not the fault of https://github.com/NixOS/nixpkgs/commit/21c8cd5db9b7384b5a4b0b836f25cabdfd73d82b.

I'd ping @NixOS/qt-kde for this, as at some point `qt6.wrapQtAppsHook` seems to start doing nothing on `$out/Applications` (or if I missed something if it never does?), which I also observed for TeXmacs last night...
