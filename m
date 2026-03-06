From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: don't prevent a degraded pool machine from booting
Date: Fri, 06 Mar 2026 00:50:57 +0000
Message-ID: <497025.c4008763526@nixpkgs.nixlore.dev>
In-Reply-To: <497025@nixpkgs.nixlore.dev>
References: <497025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497025#issuecomment-4008763526
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but it’s one more clue for users that something is wrong. How would users know it’s degraded besides manually running a pool status command? I can’t say I check my pools manually every boot.

You’re proposing a change which could increase likelihood of data loss, as users may be unaware of being in a degraded state. I’m only suggesting we log if that’s the case.
