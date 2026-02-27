From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Fri, 27 Feb 2026 17:47:47 +0000
Message-ID: <428084.c3974233645@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3974233645
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@aanderse](https://github.com/aanderse) Realistically the questions that need to be answered can only be answered experimentally by converting a bunch of services. If that should happen on a branch before getting merged, sure.
> 
> Everyone knows that importing all modules and using `enable = ...` is dogshit non-modular software engineering that would not be accepted except but for the fact that it is grandfathered in. Now we finally have a solution to that, _and_ potentially also to rampant NixOS vs Home Manager vs Nix Darwin copypasta. This is really good! Let's try to find process that doesn't involve in waiting decades more before these problems are finally fixed.

i completely agree that this is a better way forward, no arguments there. i also love the idea that overnight my project could gain dozens of services with no work on my part required. i think you really nailed it when you said this doesn't need to be merged into the `NixOS/nixpkgs` repo, though - that is one of the advantages here... we can write modules anywhere and test them out without interrupting mainline nixos. let's do that 👍
