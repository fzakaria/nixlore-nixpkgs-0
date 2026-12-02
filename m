From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.24.8 -> 18.25.1
Date: Wed, 02 Dec 2026 14:18:21 +0000
Message-ID: <594086.c7348323390@nixpkgs.nixlore.dev>
In-Reply-To: <594086@nixpkgs.nixlore.dev>
References: <594086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594086#issuecomment-7348323390
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failures are actually on aarch64-linux since it was the test VM. I re-ran the aarch64-linux build and it passed. Probably due to system contention, but I'd wonder if the tests are this fragile if we should skip them or turn of checks completely?
