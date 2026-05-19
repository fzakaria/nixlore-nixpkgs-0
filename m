From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Tue, 19 May 2026 00:45:44 +0000
Message-ID: <518204.c4483484702@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4483484702
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 thanks for the change and including the comment. I haven't seen the first iterations of it, but the one I see now is definitely worthy of its space. I assume the dispatcher should not break anyone with older CPUs, but we'll have to see it. Assuming this builds, including passthru tests we have, I support merging it. (I'm running `nixpkgs-review` on this PR for both platforms.)
