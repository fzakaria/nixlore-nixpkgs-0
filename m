From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ezquake: fix build
Date: Thu, 26 Mar 2026 16:39:47 +0000
Message-ID: <503208.c4136490506@nixpkgs.nixlore.dev>
In-Reply-To: <503208@nixpkgs.nixlore.dev>
References: <503208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503208#issuecomment-4136490506
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just looked into it and this is one solution, but I also found `minizip-ng`, which has the following "patch": https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/mi/minizip-ng/package.nix#L63-L65
> 
> wouldn't porting this to `minizip` be a better solution? are there any reasons not to do that?

`minizip-ng` actually doesn't do that, or at least that part I linked doesn't function the way I want - the fix in this PR is fine
