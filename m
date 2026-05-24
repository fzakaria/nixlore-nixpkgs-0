From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 24 May 2026 17:31:28 +0000
Message-ID: <482821.c4529482416@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4529482416
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the delay. I was waiting for 26.05 branch off; master is now on 26.11!
> 
> I had another quick skim through and didn't see any major issues. I left some minor comments and there are merge conflicts that need rebasing, though.
> 
> Ideally, someone more familiar with the vscode infrastructure would take a look (do you know anyone we can ping?). But otherwise, I'm happy to merge once you're confident.

Ill take a look at (and correct) all of the issues you identified in your last review. Good finds, I agree with pretty much all of your comments and appreciate the feedback. 

As far as "anyone that I can ping that is familiar with this package infrastructure" well, I don't know of anyone that actually knows how this works other than myself. I know there are maintainers etc but I personally have not seen anyone (that is a maintainer) have any interest in this PR.

The merge conflicts are very easy to solve obviously and only need a vscode update script run to fix. I have been doing that regularly as the force-push records reflect but I am not going to do that any more until someone is actually going to merge this.
