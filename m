From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 08:52:55 +0000
Message-ID: <557896.r5195438804@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#pullrequestreview-5195438804
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Wow! This is really impressive, and I appreciate the effort you put into this. I found a couple of nits (nothing I would consider blocking) but in general this looks great (_way_ more digestible than the previous packaging) and seems to work correctly.
If you do end up wanting to do some reformatting, it might be nice to lift some comments out of Bash strings into Nix code so that they aren't load-bearing for rebuilds, but that's not a big deal.

Reviewed-by: Samasaur1 <Samasaur1@users.noreply.github.com>
