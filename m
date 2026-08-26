From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Wed, 26 Aug 2026 13:09:11 +0000
Message-ID: <535735.c5425775137@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5425775137
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could a branch with this be cached so more people,

As elaborated in the previous reviews, somebody just needs to do the work of figuring this out with the infra people (it's a lot of compute, it's arguably worth it). Also note we've suggested a way forward that works around the need to patch glibc. There are no unsolvable problems in this PR, it's literally all a matter of doing the work.
