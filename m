From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/gitea: lots of clean up, reduce resource usage a lot
Date: Thu, 27 Aug 2026 00:15:02 +0000
Message-ID: <556119.c5432633904@nixpkgs.nixlore.dev>
In-Reply-To: <556119@nixpkgs.nixlore.dev>
References: <556119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556119#issuecomment-5432633904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because the secret is not in place for gitea actions from the beginning. I am not a fan of it and I do not want to maintain it, so if it starts to fail I am going to rip it out of the gitea test, or at least that's my plan for the moment. I do not think we want to add a generation just for this.
