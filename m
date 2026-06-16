From: "shibahex" <shibahex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partydeck: init at 0.8.6
Date: Tue, 16 Jun 2026 23:14:09 +0000
Message-ID: <522351.c4724391476@nixpkgs.nixlore.dev>
In-Reply-To: <522351@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351#issuecomment-4724391476
X-GitHub-Login: shibahex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just fyi, looks like no longer builds because of some changes made here: [57076ba](https://github.com/NixOS/nixpkgs/commit/57076ba5390b6f7a06c142f62e829870d492f7cd)
> 
> Excited for this to get merged, thanks for packaging it :)

I wonder if its just better just to fetch the github of gamescope-kbm-main so it will never break, but we miss upstream changes. anyway Im going to switch to using [this build flake](https://github.com/cseelhoff/partydeck/blob/main/flake.nix)

and maybe switch back to this package when the maintainer is more active and fixes all the problems.
