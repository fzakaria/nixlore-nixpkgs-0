From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Tue, 23 Jun 2026 19:15:20 +0000
Message-ID: <513224.c4782622209@nixpkgs.nixlore.dev>
In-Reply-To: <513224@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#issuecomment-4782622209
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * If CI is unfinished, the "enable auto merge" message explains that GitHub should merge when CI completes, unless CI fails
> * If CI has already failed, the "enable auto merge" message instead explains "nothing will happen until CI is re-run and passes"
>   
>   * In this scenario, it's also possible we don't want to enable auto-merge at all; if fixing CI requires another push (which is likely), we'll need a fresh "nixpkgs-merge-bot merge" comment anyway.

Implemented this, thank you for suggestion
