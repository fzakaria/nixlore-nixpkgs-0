From: "chrisplough" <chrisplough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 15.4.0 -> 15.5.1
Date: Sun, 27 Sep 2026 14:38:15 +0000
Message-ID: <567216.c5856796971@nixpkgs.nixlore.dev>
In-Reply-To: <567216@nixpkgs.nixlore.dev>
References: <567216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567216#issuecomment-5856796971
X-GitHub-Login: chrisplough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AWildLeon thanks for merging this! Could it get the backport release-26.05 label? We run a three-node Technitium cluster where two nodes are already on 15.5.x, and our NixOS 26.05 node can't sync cluster config with them while it's on 15.4. (I tested the 15.5.0 version, #566791, on x86_64-linux: it built, and nixosTests.technitium-dns-server passed.)
