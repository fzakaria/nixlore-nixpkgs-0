From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rakshasa: 0.16.0 -> 0.16.2
Date: Sat, 18 Oct 2025 09:38:44 +0000
Message-ID: <452870.c3418118425@nixpkgs.nixlore.dev>
In-Reply-To: <452870@nixpkgs.nixlore.dev>
References: <452870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452870#issuecomment-3418118425
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ❌ 2 packages failed to build:
> > * rtorrent
> > * rtorrent.man
> 
> I think it will break the only user of that library.

Yes, this is why I cancelled the merge. I think we need to bump both at the same time.
