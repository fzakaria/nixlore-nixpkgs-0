From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 26.9.0 -> 26.9.1
Date: Mon, 28 Sep 2026 12:52:41 +0000
Message-ID: <567722.c5870228907@nixpkgs.nixlore.dev>
In-Reply-To: <567722@nixpkgs.nixlore.dev>
References: <567722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567722#issuecomment-5870228907
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Henry-Hiles would it be possible to mark the current package as vulnerable and create another e.g. `matrix-continuwuity_latest`? I think that is more in line with our backport policies from what I've seen
> 
> Then users can just `services.matrix-continuwuity.package = pkgs.matrix-continuwuity_latest;` to update
> 
> Thoughts?

I'm not a fan of that approach, given the reason for the backport is security vulnerabilities, it should not require manual intervention to swap to a version with those fixed, IMO.
