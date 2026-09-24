From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: enforce Automation/AI policy for commit attribution
Date: Thu, 24 Sep 2026 02:10:02 +0000
Message-ID: <566358.c5806211141@nixpkgs.nixlore.dev>
In-Reply-To: <566358@nixpkgs.nixlore.dev>
References: <566358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566358#issuecomment-5806211141
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer closing the PR to adding a blocking review because of this comment: https://discourse.nixos.org/t/should-we-add-ai-tool-co-authored-by-linting-to-ci/80177/2.
But we also have the re-open message, so maybe we should just do a blocking review.
Getting late now, will look deeper into the `nixpkgs-ci` bot account and blocking review stuff tomorrow. Addressed your smaller review comments, though.
Though: If we had another bot to do blocking reviews on hygiene stuff, we could potentially also detect PR template violations (another mark of sloppy AI usage), although that might also be more suited to a regular CI error like the rest of our automation. (Should we even do a blocking review if we can do a regular CI error to similar effect?)
