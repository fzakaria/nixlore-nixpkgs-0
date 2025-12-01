From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/incus: networking.firewall.backend = nftables is not supported
Date: Mon, 01 Dec 2025 14:11:55 +0000
Message-ID: <466812.c3596758387@nixpkgs.nixlore.dev>
In-Reply-To: <466812@nixpkgs.nixlore.dev>
References: <466812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466812#issuecomment-3596758387
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why these two options aren't tightly coupled to begin with. It should be relatively simple to fix our assertion logic, but shouldn't turning one on force the other? Or get rid of one, but that ship has sailed for 25.11
