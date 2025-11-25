From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] ocamlPackages.{alcotest,algaeff,alsa,ancient,angstrom,ansiterminal,ao,arg-complete,argon2,arp,asai,asetmap,asn1-combinators,awa}: small cleaning
Date: Tue, 25 Nov 2025 12:50:01 +0000
Message-ID: <464722.c3575494375@nixpkgs.nixlore.dev>
In-Reply-To: <464722@nixpkgs.nixlore.dev>
References: <464722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464722#issuecomment-3575494375
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I’m trying to achieve in those PRs is to get rid of `useDune2`. This attribute was poorly designed (*mea culpa*) in that removing it (although it has no use) causes a hash change and therefore an unnecessary rebuild. Since I’m looking at these old derivations, I clean them up a bit. `useDune2` is still present there because they have not been updated in a long time. Libraries that are actively developed upstream and whose packages are updated often need not such a cleaning patch for the sake of cleaning: this can be done when updating.
