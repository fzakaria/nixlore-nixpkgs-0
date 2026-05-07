From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Thu, 07 May 2026 11:06:20 +0000
Message-ID: <517626.c4396550783@nixpkgs.nixlore.dev>
In-Reply-To: <517626@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#issuecomment-4396550783
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[doesn't make much sense before you're done, but note for later]
please reword your commit as `hunk: init at 0.10.0`. also, decide whether the nixpkgs package should be called `hunk` or `hunkdiff` (pname vs. package directory - afaik they don't _have to_ match but things get confusing if they don't)

last thing, take a look at the nixpkgs-vet action's output and fix everything it's yelling about
