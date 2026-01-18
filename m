From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovim: symlink treesitter grammars in the wrapper
Date: Sun, 18 Jan 2026 18:09:17 +0000
Message-ID: <479049.c3765560843@nixpkgs.nixlore.dev>
In-Reply-To: <479049@nixpkgs.nixlore.dev>
References: <479049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479049#issuecomment-3765560843
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Surprisingly, derivations from that file didn't change after this PR.
> 
> You only changed passthru 😸 This is as expected (but, to be fair, surprising without that context, and there was a chance it could have affected at least the pkgs.neovim drv)

Not really, I meant that derivations from that test file did not change, because symlinkJoin was the same

Also, no idea why there is a rebuild on vimPluginsUpdater, I don't see it locally
