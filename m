From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.59.0 -> 0.60.0
Date: Tue, 20 Oct 2026 13:26:32 +0000
Message-ID: <576203.c6291946194@nixpkgs.nixlore.dev>
In-Reply-To: <576203@nixpkgs.nixlore.dev>
References: <576203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576203#issuecomment-6291946194
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks failed, running again. While that's going I'll ask, should we just disable checks on this package? This is a large package build, that if used by people is probably on all their systems. I'd like to find ways to avoid it failing in hydra. Given the number of checks we're already skipping, upstream still on rust 1.96 so not testing newer releases, I'm questioning whether it's worth skipping them to reduce failure points.
