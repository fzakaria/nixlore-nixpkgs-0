From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: bump electron to v39
Date: Tue, 03 Feb 2026 20:19:37 +0000
Message-ID: <486574.c3843455890@nixpkgs.nixlore.dev>
In-Reply-To: <486574@nixpkgs.nixlore.dev>
References: <486574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486574#issuecomment-3843455890
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my (limited) free time I'm working on the upstream fix: https://github.com/super-productivity/super-productivity/pull/6264. Biggest time sync for me is testing the electron upgrade on various platforms (snap, android, web, flatpack, windows, osx, the list goes on). I'm glad to know 39 works well from the NixOS standpoint.

@pineapplehunter generally developers tie to specific electron versions, I wonder if we should stick to 39 (the target version) explicitly to avoid unexpected breakage from 40? Open to accepting the channel's default but wanted to at least suggest we pick the specific version.

Reasoning (may be unsound): electron is a framework so the code is tied directly to features in electron, unlike a language like golang where I also generally request people use the default version if possible because newer versions of golang aren't (typically) structurally different in how the program interacts with its inputs/outputs.

All that to say, if you want to tie to default, I can get behind it but I worry it might cause problems down the road.
