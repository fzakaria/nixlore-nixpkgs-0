From: "iljod" <iljod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.4.8 -> 2.4.9
Date: Tue, 30 Sep 2025 08:13:25 +0000
Message-ID: <446014.c3350566828@nixpkgs.nixlore.dev>
In-Reply-To: <446014@nixpkgs.nixlore.dev>
References: <446014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446014#issuecomment-3350566828
X-GitHub-Login: iljod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should never be necessary to close and open multiple PRs for the same thing due to “messed up” Git history: you can always generate a correct history locally and force-push it over your existing branch to correct the PR in place.

you are 100% correct! I'm just not that knowledgeable with git itself

I found a fix btw!

just update the hash(it changed again!)
And on line 35 make a newline and add 
gemdir = src;
