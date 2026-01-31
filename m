From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 14:58:00 +0000
Message-ID: <485596.r3732746457@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#pullrequestreview-3732746457
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for splitting it up into small chunks, it was much easier to review.

Diff looks pretty good, just to be sure I'll soon check the docs and try this on my server.

> ### After merge
> 
>     * [ ]  Wiki update
> 
>     * [ ]  PR against Forgejo's docs with the new interface

We should backport this PR to not confuse stable users after the doc updates.
