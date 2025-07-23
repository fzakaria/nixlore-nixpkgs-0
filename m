From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Wed, 23 Jul 2025 16:00:22 +0000
Message-ID: <426828.c3109239236@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3109239236
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Having functions (that aren't package expressions) at the top-level would be confusing.
> 
> Already happens a ton (just open up Noogle and scroll down past the subattrs).

Can't find an example of functions at the top-level, can you share any?



> So, `lib.kdl`?

`lib` shouldn't depend on `pkgs`. Unless the plan is a nix impl of `toKDL`.
