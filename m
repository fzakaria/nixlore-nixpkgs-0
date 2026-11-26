From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Thu, 26 Nov 2026 10:58:11 +0000
Message-ID: <497957.r6072535801@nixpkgs.nixlore.dev>
In-Reply-To: <497957@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957#pullrequestreview-6072535801
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

I've made a few specific code comments, but – certainly at present – I don't think this is an appropriate package to add to Nixpkgs:

- As @sarahec said, and per https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package, leaf packages should be ones that are likely to be used by other people, and library packages should be added in the same PR that adds their consumer.
- Per https://github.com/peterpolidoro/kicad_netlist_reader/issues/1, this repository is just packaging a script from the upstream KiCad repository. Unless there's a very good reason to use this package/fork, I think we should be using the upstream version of the script. This is particularly true given the version of the script being packaged here is missing fixes that have been made in the upstream repository.
