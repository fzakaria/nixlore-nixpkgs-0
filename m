From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Git v3 breaking changes planning
Date: Sat, 10 Oct 2026 10:09:08 +0000
Message-ID: <567918.c6096423761@nixpkgs.nixlore.dev>
In-Reply-To: <567918@nixpkgs.nixlore.dev>
References: <567918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567918#issuecomment-6096423761
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> iirc git v3 will default new repos to sha-256, now we really need a solution to flakes not supporting sha-256 [NixOS/nix#9980](https://github.com/NixOS/nix/issues/9980)
> 
> progress:
> 
> * waiting on libgit2 v2.0, which will build with sha-256 support by default, the [rc was created recently](https://github.com/libgit2/libgit2/pull/7337)
> 
> * cppnix should be getting the ability to [read local sha-256 flakes](https://github.com/NixOS/nix/pull/16349) in its next release (after 2.35.2)

Good find, thank you! I've added it to the list of sub-issues.
