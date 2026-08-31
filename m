From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: use zstd distribution and bump to 2.1.251
Date: Mon, 31 Aug 2026 03:27:36 +0000
Message-ID: <556673.c5473323208@nixpkgs.nixlore.dev>
In-Reply-To: <556673@nixpkgs.nixlore.dev>
References: <556673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556673#issuecomment-5473323208
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I follow why we should trust the raw release checksums more than the zstd checksums. If they're going to swap compressed binaries, couldn't they just do the same for uncompressed ones? 

This extra complexity also makes overriding even more work.
