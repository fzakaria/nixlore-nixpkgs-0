From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Fri, 16 Oct 2026 02:37:40 +0000
Message-ID: <540767.c6206788005@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#issuecomment-6206788005
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I  split the overrides into a separate commit, would this be acceptable?

> We should have a procedure to check for new packages with ambiguous / missing licenses when we bump the tree. Any recommendation? Grep the json files?

A simple nix expression that filters `rPackages` should work. Need to filter on `rPackages` otherwise it won't take into account the manual overrides. I think a bigger issue is how do we know when our manual overrides cease to be accurate (e.g., due to relicensing).
