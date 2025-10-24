From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 24 Oct 2025 08:20:33 +0000
Message-ID: <452306.c3441753431@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3441753431
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a matter of limited review capacity on the LLVM team. I’m interested in this work, though, as I’d like to use it by default on Darwin instead of GFortran if possible.
> 
> Rebuilds are fine – we rebuild the world every few weeks – but this should target `staging` as a result. You’ll need to rebase, as there are changes on `staging` relating to the C++ include stuff. (I’d suggest waiting a couple of days for #445668, which will cause conflicts in `pkgs/development/compilers/llvm/common/default.nix` anyway.)

Thank you for the context and guidance. I will wait for #445668 to be merged before proceeding, as you suggested.

I'll also re-target this PR to staging. I wasn't entirely clear on the distinction between master and staging—is the primary distinction that staging is for changes like this that are expected to trigger large-scale rebuilds? This work was originally based on `staging`. Should I prioritize `staging` for any work similar to this in the future?
