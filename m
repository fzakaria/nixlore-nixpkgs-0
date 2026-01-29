From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsyncthingtray: remove
Date: Thu, 29 Jan 2026 05:08:39 +0000
Message-ID: <484956.c3815517362@nixpkgs.nixlore.dev>
In-Reply-To: <484956@nixpkgs.nixlore.dev>
References: <484956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484956#issuecomment-3815517362
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using that too, it's home-manager's default, but went looking for alternatives only to realise there's virtually none.


---

I wanted to switch to switch syncthing to use unix sockets to avoid picking per-user ports, but the tray doesn't support them yet (https://github.com/Martchus/syncthingtray/issues/338).
