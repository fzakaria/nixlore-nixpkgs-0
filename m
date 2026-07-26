From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd*: update
Date: Sun, 26 Jul 2026 13:32:57 +0000
Message-ID: <545040.c5083691194@nixpkgs.nixlore.dev>
In-Reply-To: <545040@nixpkgs.nixlore.dev>
References: <545040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545040#issuecomment-5083691194
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay... weird. I think that's unrelated to the security bumps though, so I think this is ready for merge?

Yeah it's unrelated.

> Edit: also, quick suggestion for npb: could be nice if it included build logs (or tails) for failures, as nixpkgs-review does

Yep good idea, thanks! I've been thinking about that; haven't yet looked into how specifically nixpkgs-review filters the logs. One idea I've had is that to use GitHub's ability to upload files if you drag-and-drop them into PR comments, since then it could include the _whole_ log instead of just a snippet of it.
