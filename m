From: "TimQuelch" <TimQuelch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kubernetes: kube-apiserver restarted every 30 minutes
Date: Mon, 31 Aug 2026 08:20:40 +0000
Message-ID: <434442.c5475711360@nixpkgs.nixlore.dev>
In-Reply-To: <434442@nixpkgs.nixlore.dev>
References: <434442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434442#issuecomment-5475711360
X-GitHub-Login: TimQuelch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a while since I looked at this, so my memory isn't fresh. I think I misspoke  or misunderstood when writing out that comment, however the code is correct and works as expected.

The problem is the CN is being set as both the hosts and the CN value. In that code snippet I posted it modifies the hosts field to remove the `:` but leaves the CN field as is.
