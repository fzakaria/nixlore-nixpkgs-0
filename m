From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: use nixos-render-docs from tree
Date: Sat, 27 Jun 2026 08:34:36 +0000
Message-ID: <535702.c4816114593@nixpkgs.nixlore.dev>
In-Reply-To: <535702@nixpkgs.nixlore.dev>
References: <535702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535702#issuecomment-4816114593
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently that's NixOS Cache. The Nixpkgs CI cachix would also be acceptable, if we can be confident the majority of PRs would end up building an identical nixos-render-docs drv. [↩](https://github.com/NixOS/nixpkgs/pull/535702#user-content-fnref-1-08078006491019f3d55ab431265951ba)

I'm pretty certain the largest majority of all PRs would use the same nixos-render-docs. docs prs that change nixos-render-docs would usually not be mixed with stdenv changes. Since they are totally different scopes.

As you noticed we use the *from-tree nixos-render-docs* for building the *nixos manual* and it doesnt seem to be a problem. We can try using the same *from-tree nixos-render-docs* which is already cached at this point for also building the nixpkgs-manual.
