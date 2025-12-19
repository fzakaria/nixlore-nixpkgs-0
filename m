From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 19 Dec 2025 19:29:43 +0000
Message-ID: <472119.c3676280467@nixpkgs.nixlore.dev>
In-Reply-To: <472119@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#issuecomment-3676280467
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Alright, I finished perusing all these plugins that referenced `nvim-treesitter` and categorized them with whether they need an update or not.
> 
> Thanks for all the heavy lifting! Will wait for your PRs to be merged before changing anything here

Np, they should be merged now. 

>suggestion: shall we add an evaluation warning if the nvim wrapper has both nvim-treesitter and nvim-treesitter-legacy?

I think it makes sense if we choose to support this concept. We wouldn't want to surprise anyone by causing the collision.
