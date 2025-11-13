From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: custom remediation messages
Date: Thu, 13 Nov 2025 15:09:05 +0000
Message-ID: <456908.c3528253301@nixpkgs.nixlore.dev>
In-Reply-To: <456908@nixpkgs.nixlore.dev>
References: <456908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456908#issuecomment-3528253301
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'ma close this for now: we're postponing the "mandatory consistency" change, which was the reason for urgency.

@LuNeder @ruffsl you bring up important points, but they were offtopic for this PR; I encourage you to open a tracking issue with the documentation and cuda labels, and/or prepare respective PRs.

I hope to revisit this at the start of the next release cycle, because I feel quite skeptical about the idea of rolling out a full-blown _and_ performance-optimized RFC implementation in a single step, which is where https://github.com/NixOS/nixpkgs/pull/338267 might have been throttling
