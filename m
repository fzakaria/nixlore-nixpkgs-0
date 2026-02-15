From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: drop packages unmaintained upstream
Date: Sun, 15 Feb 2026 21:41:08 +0000
Message-ID: <490832.c3905233723@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832#issuecomment-3905233723
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm... Most of them are not very used much and security could be a concern here 🤷

I think we can discuss whether individual packages are worth keeping from a security and usability perspective but the initial PR didn't do that.

> There is no real policy for removing old packages but I don't think we got much out of keeping packages that aren't maintained in `nixpkgs` + `upstream` and aren't getting used.

Perhaps it's worth adding such policy. Do we have some statistics on package usage to have some numerical criteria?
