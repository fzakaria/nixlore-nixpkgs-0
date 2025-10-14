From: "BlackDark" <BlackDark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configarr: add package
Date: Tue, 14 Oct 2025 23:00:46 +0000
Message-ID: <452059.c3403904897@nixpkgs.nixlore.dev>
In-Reply-To: <452059@nixpkgs.nixlore.dev>
References: <452059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452059#issuecomment-3403904897
X-GitHub-Login: BlackDark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, welcome to Nixpkgs. While the up-stream seems to meet the maintenance guidelines, I would note that packages do require the ability of the maintainer to actively maintain the package in Nixpkgs. Since you ostensibly haven't use Nix before and so far have not tested it, that is questionable.
> 
> https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
> 
> 
> 
> I would also note the commit conventions, these allows bots and scripts to easily know what the expect from commits
> 
> https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
> 
> 
> 
> While you wrote your name down as a maintainer, you did not actually add yourself to the maintains list. Nix is a full turing-complete language, not just a funny macro system, and Nixpkgs is very large monorepo of Nix code. 
> 
> 
> 
> I wonder what this commit has over the other commit? This commit doesn't not build configarr from source, which since it is FOSS software and uses frameworks (pnpm and such) that Nixpkgs easily supports, that is always preferred over using up-stream sources for the following reasons:
> 
> - Uses Nixpkgs-build sources
> 
> This means it will usually be easier to work without patching elf files.
> 
> - Receives security patches
> 
> This means that Nixpkgs is not reliant upon upstream to make a release whenever there is an security patch in Node or another dependency.
> 
> 
> 
> 
> 
> Note that Nix is not NixOS-exclusive, any Linux user can use Nix as it is a distro-agnostic build system. It's often supplied by repos:
> 
> https://repology.org/project/nix/versions
> 
> 
> 
> That can help you test your package. You can take a look here for some pointers:
> 
> https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm

Thanks for the heads up and references for how to get started with nix.
So it's good practices building the projects from the sources like the other PR is doing? In that case it of course makes sense going that way.

Not sure why people asked me especially in regards to nix that a cli binary would be nicer to have.

Closing in favor of the original PR.

Thanks for the good comment! @RossSmyth
