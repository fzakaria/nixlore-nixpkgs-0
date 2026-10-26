From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Mon, 26 Oct 2026 14:26:13 +0000
Message-ID: <572618.rc4378381903@nixpkgs.nixlore.dev>
In-Reply-To: <572618.patch.f6d2fa767426@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev> <572618.patch.f6d2fa767426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#discussion_r4378381903
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/forked-yhub.patch b/pkgs/by-name/la/lasuite-docs-yhub-server/forked-yhub.patch
> @@ -0,0 +1,31 @@
> [...]
> +--- a/src/yhub-server/yarn.lock
> ++++ b/src/yhub-server/yarn.lock
> +@@ -823,10 +823,9 @@
> +   resolved "https://registry.yarnpkg.com/@y-crdt/yn/-/yn-0.1.4.tgz#8cd8329bcf0b30a7614a10fbd1018dde5ab54f45"
> +   integrity sha512-BrRpTE4tvONSx+hYXbpZERu7Cx3/xyHFNXKNnBd9/maTJNsCGaVwfkfH3PN9fx/IrIXxa3GTjX0t8zJam273BQ==
> + 
> +-"@y/hub@0.10.1":
> ++"@y/hub@https://github.com/ma27/yhub#69f99af6c59b88f4120524d35b92a5c5f943b335":

Right now this targets the master of my fork rather than the PR branch which has two differences:

* for simplicity's sake, the dist-part is checked into Git (the published NPM package has both the code + type definitions for tsc AFAIU)
* the commit is the same, though it was reworded from "WIP" on my PR branch.

Unless y/hub is really quick with merging, this should be cleaned up before we send this.
