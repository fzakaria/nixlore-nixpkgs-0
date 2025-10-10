From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.0.11 -> 2.0.13
Date: Fri, 10 Oct 2025 02:17:24 +0000
Message-ID: <450398.c3388049673@nixpkgs.nixlore.dev>
In-Reply-To: <450398@nixpkgs.nixlore.dev>
References: <450398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450398#issuecomment-3388049673
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR is correct, however, there must be only 1 commit only, not 2.

Don't close the PR, there's no need. 
Here are the steps to fix it:

1. Switch it in draft
2. Rebase it on top of master, this will remove the last merge commit you made. 
3. Push it , use --force flag
4. Remove draft mode only if it is ok
5. Please don't close and recreate the PR, everything can be done here. There's plenty of material out there to help you in case of troubles.

Good luck !
