From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes-tui: init at 0.6.0
Date: Mon, 24 Aug 2026 22:00:07 +0000
Message-ID: <556139.c5401953565@nixpkgs.nixlore.dev>
In-Reply-To: <556139@nixpkgs.nixlore.dev>
References: <556139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556139#issuecomment-5401953565
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbek commenting `@NixOS/nixpkgs-ci retry` does not trigger CI to retry; it just pings members of the CI team.

For the record, the `Test` workflow only exists to exercise changes to the workflows themselves; it isn't needed for our "required status checks". It's only relevant when a PR touches CI workflow files.

I'll manually re-trigger a retry to get everything green, though.
