From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aliases: cleanups and keep-sorted
Date: Sun, 26 Oct 2025 16:59:01 +0000
Message-ID: <455735.c3448695816@nixpkgs.nixlore.dev>
In-Reply-To: <455735@nixpkgs.nixlore.dev>
References: <455735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455735#issuecomment-3448695816
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Note: throw '' need to be replaced with throw " for keep sorted to work
> > 
> > 
> > Oh, I didn't notice that, let me see whether I broke that with the latest drop of that commit.
> 
> Indeed, I see what you mean. It's odd that treefmt ran mostly fine the first time - and only when I ran it again, it started to break everything. I put that commit back in.

Does `block=yes` fix this? https://github.com/google/keep-sorted?tab=readme-ov-file#blocks
