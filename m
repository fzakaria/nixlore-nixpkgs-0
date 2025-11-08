From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3: 3.2.24 -> 3.2.26; sdl2-compat: 2.32.56 -> 2.32.58
Date: Sat, 08 Nov 2025 21:11:20 +0000
Message-ID: <457099.c3506916497@nixpkgs.nixlore.dev>
In-Reply-To: <457099@nixpkgs.nixlore.dev>
References: <457099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457099#issuecomment-3506916497
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sdl3 merged a fix upstream, but what do we do about pygame? we can't really re-roll the sdl upgrade on staging-next, so how do we botch-fix it? Fetch the PR we have against python, and just disable the remaining test for now?
