From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: Cannot find module 'tree-sitter-htesyypn.node'
Date: Tue, 05 Aug 2025 15:10:36 +0000
Message-ID: <430293.c3155619287@nixpkgs.nixlore.dev>
In-Reply-To: <430293@nixpkgs.nixlore.dev>
References: <430293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430293#issuecomment-3155619287
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this fix the error about tree-sitter in bash tool? I know #430317 and it does not fix it.
> 
> 
> 
> To replicate, prompt claude-sonnet-4 with
> 
> 
> 
> > Please try running a simple echo command and see if the tool is problematic
> 
> 
> 
> And it gives
> 
> 
> 
> ```
> 
> Bash Test echo command functionality
> 
> 
> 
> ResolveMessage: Cannot find module '/$bunfs/root/../../../tree-sitter-zw03zjvh.node' from '/$bunfs/root/opencode'
> 
> ```
> 
> 
> 
> I'm using opencode v0.3.112 from nixpkgs.

Just referencing https://github.com/NixOS/nixpkgs/pull/430634#issuecomment-3148558416
