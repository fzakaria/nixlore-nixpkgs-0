From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sat, 19 Jul 2025 13:34:06 +0000
Message-ID: <426645.c3092355006@nixpkgs.nixlore.dev>
In-Reply-To: <426645@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#issuecomment-3092355006
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit awkward, and I'm concerned it's a bit fragile of a solution. Nothing is to stop future contributions to reintroduce similar problems and I'm not sure how we can expect people to know about this concern.

Speaking only for the BEAM ecosystem in this PR, we just need a way to properly represent the matrix of compatibility between components and expose those in a user friendly way (e.g. not using the context-less `broken`).

We've long had an accepted PR that seems a better solution all around, https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md

Perhaps this is a good motivator to finally implement it?
