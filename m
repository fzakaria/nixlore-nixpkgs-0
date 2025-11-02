From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Partially revert "linux: drop hacky passing around of positions"
Date: Sun, 02 Nov 2025 09:01:43 +0000
Message-ID: <457651.c3477693910@nixpkgs.nixlore.dev>
In-Reply-To: <457651@nixpkgs.nixlore.dev>
References: <457651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457651#issuecomment-3477693910
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Though it's a little unsettling to see how my shitty fix to repair ofborg pings a few years abck accidentally became load-bearing :melting_face: 

To be clear, the reason I didn't object is because it fixes a somewhat legit use-case of conditionally applying kernel patches.

One can argue about what you want to jump into when "nix edit"ing a package and I think that opening the generic builder is also a valid answer. For me, this is something a Nix implementation should give answers to, though.
