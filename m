From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] kitty: 0.48.2 -> 0.49.0
Date: Wed, 30 Sep 2026 02:55:44 +0000
Message-ID: <567503.c5903153753@nixpkgs.nixlore.dev>
In-Reply-To: <567503@nixpkgs.nixlore.dev>
References: <567503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567503#issuecomment-5903153753
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd merge it. It's a workaround to unblock a security backport. It's quicker and easier than cherry-picking patches, and allows stable users to keep using kitty. Feel free to go picking patches instead if you'd prefer. Otherwise I've opened https://github.com/NixOS/nixpkgs/pull/568476 instead of pushing here since it seems to be controversial.
