From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop usage of nixfmt-rfc-style alias
Date: Wed, 13 Aug 2025 16:32:37 +0000
Message-ID: <433100.c3184620400@nixpkgs.nixlore.dev>
In-Reply-To: <433100@nixpkgs.nixlore.dev>
References: <433100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433100#issuecomment-3184620400
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MattSturgeon, is this change compatible with the intent of https://github.com/NixOS/nixpkgs/issues/425583?

No, this should be reverted as it is too premature to stop using the alias in documentation, `nix-shell -p`, etc.
