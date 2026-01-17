From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncps: fails, db migration path since v0.5.2 -> v0.6.0 (PR #477912)
Date: Sat, 17 Jan 2026 21:09:32 +0000
Message-ID: <480598.c3764345812@nixpkgs.nixlore.dev>
In-Reply-To: <480598@nixpkgs.nixlore.dev>
References: <480598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480598#issuecomment-3764345812
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @kalbasit for the quick fix!

> specially with the new options in release (>6.x.x) for timeouts it opens a lot of new use-cases for narrow networks, mobile nix laptops and (partially) offline devices

@paepckehh, Is there documentation/discussion about this somewhere?

Or is it simply that I could run ncps on my laptop, have it point to another ncps running on my home server, and the timeouts would just mean that I can still use the local ncps even when my home lan ncps is not reachable?
