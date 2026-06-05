From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk
Date: Fri, 05 Jun 2026 22:40:53 +0000
Message-ID: <527155.c4636138770@nixpkgs.nixlore.dev>
In-Reply-To: <527155@nixpkgs.nixlore.dev>
References: <527155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527155#issuecomment-4636138770
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using Nix or Lix?

nix 2.34.7

> edit: actually maybe it's just the order things are downloaded in

I think so, after sorting the diff is just cosmetic differences.

> So the "funny" thing is, the hash seems to depend on the country you are running the build from. If I build this using ProtonVPN from the US I get yet another hash.
> 
> That can't be good?

I have no idea of what could be causing the issue. Since hydra doesn't cache it and therefore the build will fail in some regions.
