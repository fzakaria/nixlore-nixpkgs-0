From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: disable version check
Date: Fri, 29 May 2026 09:12:28 +0000
Message-ID: <525144.c4573020531@nixpkgs.nixlore.dev>
In-Reply-To: <525144@nixpkgs.nixlore.dev>
References: <525144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525144#issuecomment-4573020531
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/opencode/package.nix#L109

That just defines the environment variable during build time not runtime. I think it should be set with the wrapper

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/opencode/package.nix#L127-L137
