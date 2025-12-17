From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: clevis support for all filesystems, not just those needed for boot
Date: Wed, 17 Dec 2025 23:16:50 +0000
Message-ID: <466852.c3667556013@nixpkgs.nixlore.dev>
In-Reply-To: <466852@nixpkgs.nixlore.dev>
References: <466852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466852#issuecomment-3667556013
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never used clevis so really can't speak to the change in behavior. Ideally if this is important stuff, I'd like to see it exercised in a nixos test so we can ensure it doesn't break in the future. Please consider adding a new test or to an existing test if this feature is important to you.

code-wise it looks fine and the existing test suite passed so I'm going to merge.
