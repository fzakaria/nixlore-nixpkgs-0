From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sun, 19 Oct 2025 03:56:25 +0000
Message-ID: <452898.r3353937280@nixpkgs.nixlore.dev>
In-Reply-To: <452898@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#pullrequestreview-3353937280
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I don't think the change to lib-override-helper.nix will cause many rebuilds, but I may have missed something. I assume nixpkgs-ci (or some other bot) will automatically update the rebuild-* labels?

Nixpkgs CI only counts rebuilds for packages built by hydra.nixos.org.  Currently, we do not build elisp packages there so our CI will report 0 rebuilds.

I guess other tools, such as @panchoh's `nixpkgs-review` [report][1], have similar behavior.

This PR will causes some rebuilds.  It is not a big deal since we are fixing an issue here.

[1]: https://github.com/NixOS/nixpkgs/pull/452898#issuecomment-3417823368

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
