From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipekit: init at 6.65.5
Date: Wed, 27 May 2026 13:40:57 +0000
Message-ID: <522171.c4555051187@nixpkgs.nixlore.dev>
In-Reply-To: <522171@nixpkgs.nixlore.dev>
References: <522171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522171#issuecomment-4555051187
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the review @tomasriveral. I made the changes you requested.
> 
> 1. The commits are now switched for the maintainer update added first
> 
> 2. The version check hook is added. I verified that the built binary prints the correct version
> 
> 
> 
> Here's the nixpkgs-review output:
> 
> ```
> 
> --------- Report for 'x86_64-linux' ---------
> 
> 1 package built:
> 
> pipekit
> 
> ```


LGTM. I want to quickly launch a run of nixpkgs-review-gha (like nixpkgs-review but on all platforms via GitHub actions), but GitHub actions seem down. I'm gonna retry later ;)

If it goes well, I'll approve the PR.
