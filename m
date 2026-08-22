From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: replace systemd dependency with systemdMinimal
Date: Sat, 22 Aug 2026 02:12:52 +0000
Message-ID: <555253.c5377302394@nixpkgs.nixlore.dev>
In-Reply-To: <555253@nixpkgs.nixlore.dev>
References: <555253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555253#issuecomment-5377302394
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn’t need to go to staging, but the tests should be run before merging. 

If we can eliminate the dependency completely let’s do so. I don’t know why this is here to begin with and systemd likely can be an optional dependency.
