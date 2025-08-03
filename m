From: "gvarph" <gvarph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.112 -> 0.3.122
Date: Sun, 03 Aug 2025 20:21:35 +0000
Message-ID: <430634.c3148676693@nixpkgs.nixlore.dev>
In-Reply-To: <430634@nixpkgs.nixlore.dev>
References: <430634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430634#issuecomment-3148676693
X-GitHub-Login: gvarph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this fix the error about tree-sitter in bash tool? I know #430317 and it does not fix it.
> 
> To replicate, prompt claude-sonnet-4 with
> 
> > Please try running a simple echo command and see if the tool is problematic
> 
> And it gives
> 
> ```
> Bash Test echo command functionality
> 
> ResolveMessage: Cannot find module '/$bunfs/root/../../../tree-sitter-zw03zjvh.node' from '/$bunfs/root/opencode'
> ```
> 
> I'm using opencode v0.3.112 from nixpkgs.

Sadly it does not for me.

I still get it even when running directly from the source branch
