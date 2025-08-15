From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] carapace: 1.3.3 -> 1.4.1
Date: Fri, 15 Aug 2025 07:56:05 +0000
Message-ID: <433904.c3190880454@nixpkgs.nixlore.dev>
In-Reply-To: <433904@nixpkgs.nixlore.dev>
References: <433904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433904#issuecomment-3190880454
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 433904` Commit: `f71219bb93866f4006f0459dc7f691a3db595881`
> 
> ### `x86_64-linux`
> ❌ 4 packages failed to build:
> ✅ 3 packages built:
> Error logs: `x86_64-linux`
> nushell
> nushellPlugins.gstat
> nushellPlugins.polars

Attempting rerun on a local build-server rather than my workstation, for some reason my local machine seems to be having some issues with building packages. Hopefully the next nixpkgs-review comment will have all files building successfully

Only problem is that my build-server is kinda old and for some reason when building packages with nix it always seems to max out a single core rather than distributing the load, it took around 20-30 minutes to build the most up to date version of gitlab-ee
