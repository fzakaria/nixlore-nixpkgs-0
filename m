From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.git: 2.31pre20250712_b1245123 -> 2.32pre20250919_07b96c1d
Date: Fri, 19 Sep 2025 15:01:52 +0000
Message-ID: <444089.c3312550995@nixpkgs.nixlore.dev>
In-Reply-To: <444089@nixpkgs.nixlore.dev>
References: <444089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444089#issuecomment-3312550995
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should we have a better knob for controlling the SONAME then?
> 
> Better in what way? The change you're [proposing over in Nix](https://github.com/NixOS/nix/pull/14018) knows about "pre" which comes from here:
> 
> https://github.com/NixOS/nix/blob/3a687eeb4f64c3f9266b2c0b12d8993c72541aed/packaging/components.nix#L32
> 
> which seems fine in the context of the project.
> 
> I don't see a path to make a version that conforms to the Nixpkgs "unstable-" style and also the one that's upstream....
> 
> so the path of least resistance is to keep what's here, plus your new PR.

https://github.com/NixOS/nix/commit/40c9fe31f218308749b1177db33d8df8bdc0c159
