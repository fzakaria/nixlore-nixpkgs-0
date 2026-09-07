From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Mon, 07 Sep 2026 17:46:41 +0000
Message-ID: <468378.c5574096245@nixpkgs.nixlore.dev>
In-Reply-To: <468378@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#issuecomment-5574096245
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"They don't" and "if they accepted one [...], that gets used" are mutually exclusive as I understand them? In particular, I think (finding and) using the "one that they accepted" is a form of SAT, albeit with a greedy solution...

> allowUnfreePredicate and all the other license checks should be moved to meta.problems

I don't think we have a machinery for that ready, do we?
In any case, I'm of the opinion that we should do something about the signature issue before the release, and reverting good work like this is barely an option...

> ...all these AI-contributes kinda take a way my fun on reviewing and writing prs. (NixOS is a hobby for me)

I can relate...
