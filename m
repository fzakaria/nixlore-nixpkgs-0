From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Sun, 03 Aug 2025 13:44:06 +0000
Message-ID: <430490.c3148433490@nixpkgs.nixlore.dev>
In-Reply-To: <430490@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#issuecomment-3148433490
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > my biggest question with this PR is how can i view the documentation for this? whenever i write nixos modules i can easily build the nixos manual and view the options... i don't know how to do that here 🤔
> 
> `nix-build nixos/release.nix -A manual.x86_64-linux` should do.

i guess there was a misunderstanding - as stated i know how to build the manual... i don't know where to look for rendered modular services options, though



> That beign said, can you provide a link with some context?
> 
> Because I'm not sure I know the current state behind these ideas and thus I don't know how much effort it'd be to maintain/test this.

there is no maintenance required on your part - [modular services](https://github.com/NixOS/nixpkgs/pull/372170) are _highly_ experimental and opt in... on top of that they could always be removed if they become a hassle due to being highly experimental
