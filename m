From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Awesome
Date: Mon, 25 May 2026 00:26:09 +0000
Message-ID: <523345.c4530660519@nixpkgs.nixlore.dev>
In-Reply-To: <523345@nixpkgs.nixlore.dev>
References: <523345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523345#issuecomment-4530660519
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell the issue stems from a glib update (which makes sense, that's the kind of thing to go through staging).
I haven't fully dug into this, but *lgi* seems to have an upstream issue for this:

- https://github.com/lgi-devs/lgi/issues/362
