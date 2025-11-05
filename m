From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/pinned: update
Date: Wed, 05 Nov 2025 12:14:24 +0000
Message-ID: <458791.c3490883723@nixpkgs.nixlore.dev>
In-Reply-To: <458791@nixpkgs.nixlore.dev>
References: <458791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458791#issuecomment-3490883723
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was expecting this formatter to stay disabled until it was properly fixed in treefmt-nix.

Let's not block re-enabling on that. If the issue reoccurs before there's a proper fix, we can always disable biome again.

I agree it'd be better to be able to disable the validation though, maybe I'll find time to send a PR.
