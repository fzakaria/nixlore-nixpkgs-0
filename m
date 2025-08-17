From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Sun, 17 Aug 2025 23:49:18 +0000
Message-ID: <433057.r3126499828@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#pullrequestreview-3126499828
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this I understand now why you weren't keen to spend time and resources implementing CI that validates we can still eval with the specified minver.

At this point the minimum features list is _effectively_ still just a minver, at least with respect to `builtins.nixVersion`, but there is room for it to grow over time and potentially diverge from a specific reference implementation.
