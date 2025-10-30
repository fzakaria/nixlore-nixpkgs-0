From: "dennisoderwald" <dennisoderwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: VM agent isn't currently running (>= 6.17) [incus-agent is not longer available]
Date: Thu, 30 Oct 2025 23:44:57 +0000
Message-ID: <457018.c3470726822@nixpkgs.nixlore.dev>
In-Reply-To: <457018@nixpkgs.nixlore.dev>
References: <457018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457018#issuecomment-3470726822
X-GitHub-Login: dennisoderwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, Adam, for giving this some more thought.

> If it matters to you, you could cherry pick all the backport commits and open a PR. I’d probably skip the agent split PR and just focus on version bumps.

I'm afraid that this exceeds my knowledge of NixOS and possible courses of action at this point in time. I am currently evaluating whether I can simply do without the Incus Agent temporarily. From my point of view, this only affects Web SSH and the ability to jump into the VMs. Or am I overlooking something?
