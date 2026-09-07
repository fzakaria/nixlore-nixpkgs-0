From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `optional cond [...]`
Date: Mon, 07 Sep 2026 23:11:32 +0000
Message-ID: <560097.r5135702795@nixpkgs.nixlore.dev>
In-Reply-To: <560097@nixpkgs.nixlore.dev>
References: <560097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560097#pullrequestreview-5135702795
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the problem and agree that CI should prohibit this. But we already have a tool for parsing Nix files and enforcing that they meet certain criteria: [nixpkgs-vet](https://github.com/NixOS/nixpkgs-vet). I think this should be implemented there, and therefore have created NixOS/nixpkgs-vet#301, based on this work, for that.

I'd be happy to merge the treewide, of course.
