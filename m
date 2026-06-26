From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Fri, 26 Jun 2026 18:17:45 +0000
Message-ID: <535735.c4812277972@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-4812277972
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhm why does it have an open todo-list and says "Draft" in the body when the PR isn't? ANd I want to see your basement if you can nixpkgs-review this :p 
> 
> Anyways, blocking preemptively to make sure no overexcited committer merges this.
> 
> Yes, I know of the original PR and I do want to see it eventually.
> 
> However, downstream glibc patches are a massive danger-zone since we affect literally every process (short of static builds with musl, I know I know) of something built with Nix. I'll need to reserve a bunch of hours to look into this and this absolutely won't happen in the next few weeks.

Thank you! @Mic92 is also going to run a bunch of smoke tests.
