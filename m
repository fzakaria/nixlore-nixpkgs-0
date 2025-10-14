From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: set proper derivation names for various tests
Date: Tue, 14 Oct 2025 18:17:23 +0000
Message-ID: <452014.c3403074183@nixpkgs.nixlore.dev>
In-Reply-To: <452014@nixpkgs.nixlore.dev>
References: <452014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452014#issuecomment-3403074183
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please drop the incus tests from this list. The all test is the only one that is really needed to be run anyway, as the rest only exist for more targeted testing in passthru tests. I’ve also been making progress on a big rewrite and would rather not rebase again for this change. I’ll look into including this in my refactor.
