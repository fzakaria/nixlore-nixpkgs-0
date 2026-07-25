From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sat, 25 Jul 2026 18:25:19 +0000
Message-ID: <535735.c5079873068@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5079873068
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 It has been a month since I opened the PR and I'm still waiting on your review, I think we should test this in staging instead of gatekeeping it.

There's nothing in here that can't be changed later (given that patchelf is already released), while we can gather the data how many packages fail on these changes.
