From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: simplify generic builder and overriding
Date: Wed, 08 Oct 2025 12:13:04 +0000
Message-ID: <448033.c3381228376@nixpkgs.nixlore.dev>
In-Reply-To: <448033@nixpkgs.nixlore.dev>
References: <448033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448033#issuecomment-3381228376
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was a bit surprised that removing some of the pinned versions didnt break more, but all has built.

My expectation is that none of the versions should have changed, it's just an update to how they're being passed around. So I didn't expect any breakage, and in fact it could fix some edge cases where erlang/elixir were mixed from the top-level attrs.
