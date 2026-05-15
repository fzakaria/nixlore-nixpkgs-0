From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dillo: 3.2.0 -> 3.3.0, add update script
Date: Fri, 15 May 2026 07:12:58 +0000
Message-ID: <513845.c4457773420@nixpkgs.nixlore.dev>
In-Reply-To: <513845@nixpkgs.nixlore.dev>
References: <513845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513845#issuecomment-4457773420
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why are we fetching from the mirror?
> 
> So do you think using an src to `fetchgit` is better than using an regular API? I don't think using a mirror is a bad idea, if the author of dillo cannot sync dillo correctly it's their fault.

For another reason, it could be `nix-update-script` friendly.
