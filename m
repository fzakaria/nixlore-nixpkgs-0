From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] firefox-unwrapped: 141.0.2 -> 141.0.3
Date: Fri, 08 Aug 2025 06:07:02 +0000
Message-ID: <431909.c3166682296@nixpkgs.nixlore.dev>
In-Reply-To: <431909@nixpkgs.nixlore.dev>
References: <431909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431909#issuecomment-3166682296
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But they are built against different dependencies on the stable branch, so how can you approve this without testing?

@mweinelt You're absolutely right, I should have tested it locally. Clearly it's a lack of my understanding of the organization's process, and I do apologize for that. I thought I was helping by reviewing, but if it's just creating noise, I'll refrain from doing so in the future.

And what should be done about the ~1250 (~62% ?) or so PRs which have been automatically backported and merged to release-25.05 without any comment? I guess they were all individually tested by the person who merged them? Without any comment, how would anyone know it was even reviewed, let alone tested? https://github.com/NixOS/nixpkgs/pulls?page=52&q=is%3Apr+sort%3Acomments-asc+%22Backport+release-25.05%22+is%3Aclosed+author%3Aapp%2Fnixpkgs-ci

I agree with you about the level of testing that should be given to each change individually, even automatic backports to the latest stable release. But do your expectations match the reality of what's actually happening within the project? I'm not trying to be antagonistic, I am genuinely trying to understand. I counted the number of PRs merged to 25.05 without any comment, purely to demonstrate what happens _most_ of the time.

If some follow the prescribed process, and others don't, what should be done? If the rule does not even approximate what actually happens in reality, then something should probably change, no?

Your concerns are warranted and I'm glad you raised them. My question is, do they apply more broadly to the project than just this PR, and if so, shouldn't merges without any comment be the exception and not the rule?
