From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Sat, 18 Oct 2025 14:26:21 +0000
Message-ID: <445120.c3418468050@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#issuecomment-3418468050
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW regarding the latest changes you made: I have poked at making the stdlib libraries their own derivations before but since I always ended up just building them one extra time instead of building them in a different location I ended up deciding not to for the time. I actually wonder if they wouldn't make more sense as outputs of the compiler derivation rather than separate derivations given the way the compiler depends on them and also builds them all as part of one bootstrap process.
