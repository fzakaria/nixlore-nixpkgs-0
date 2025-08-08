From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Fri, 08 Aug 2025 15:33:47 +0000
Message-ID: <432020.c3168325734@nixpkgs.nixlore.dev>
In-Reply-To: <432020@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#issuecomment-3168325734
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There are still 2 occurrences of the version attribute, this is wrong.
> > How about a different approach here? You're doing that to get the a revision ID, how about doing like in here?
> > https://github.com/NixOS/nixpkgs/blob/9e4218613d3bf5601aef760f4301997183198294/pkgs/by-name/gl/glab/package.nix#L24
> 
> The version number is used in two places in package.nix: once as the tag for fetchFromGitHub, and once as the version attribute for the package. This is not a mistake—Nix needs the tag to fetch the correct source code, and the version attribute to declare the package version.

Yes, but please define it only once. There's no need to add so much complexity in the nix file for doing what you're doing.
