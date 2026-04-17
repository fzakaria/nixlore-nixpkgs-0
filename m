From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: simplify postgresqlWithPackages function
Date: Fri, 17 Apr 2026 14:36:16 +0000
Message-ID: <509892.c4268961841@nixpkgs.nixlore.dev>
In-Reply-To: <509892@nixpkgs.nixlore.dev>
References: <509892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509892#issuecomment-4268961841
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can not look into the head of every maintainer and know about possible future plans that they have.

Nobody said that you have to. That being said, this is literally the reason why it's generally advised to reach out to people (though this applies to larger changes, sure).

> This PR improves the structure of the code that is on current master. Your future plans should not keep us from improving the current code that we have today. Your future plans should not keep us from improving the current code that we have today. Outsourcing postgresqlWithPackages to a new file in the future is not made significantly harder through this change.

Without this change, it's trivially copying the block out, so I disagree. Or in other words, if we want to go into another reason, there's no point in moving a single function around. I don't consider this sufficient improvement to bother tbh.

And with all due respect, it's not to be taken for granted that changes are being merged because you feel they improve some code.

> Offtopic: I actually think the postgresqlWithPackages function should not exist at all. It could be replaced with an override. We do not need to build our own recursing mechanism if override already provides that for us.

Why are you filing two consecutive small-scale PRs on a function you want to see removed then?

That being said, not sure I follow, can you expand on that idea, please?
