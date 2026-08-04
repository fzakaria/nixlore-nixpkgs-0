From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Tue, 04 Aug 2026 18:22:55 +0000
Message-ID: <548704.c5182990675@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5182990675
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll just summarize my personal takeaway from a discussion on Matrix we had on this:

We need to clean up nixpkgs and doing that is hard. Especially if there is only a couple of people having to go through hundreds of packages). Mistakes can happen and it's easy to fix them.

There is currently a policy for changes like this to be mergeable in 1 week by comitters. This is what happened here. Nobody gave any (negative) feedback on whether this was acceptable or not and it is very unlikely anybody would have complained in any sort of reasonable time if this had stayed up longer.

There are sometimes situations where the only reasonable thing to do is to potentially break things and then fix them up when people complain. Ideally we would have many more maintainers and then this would all be easy.

Plus changes like this go on unstable - if things break you can either not update, fix them or, if you are running some critical system, use NixOS stable.
