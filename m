From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vampire: 5.0.1 -> 5.1.0
Date: Tue, 01 Sep 2026 06:24:24 +0000
Message-ID: <553227.rc3901333119@nixpkgs.nixlore.dev>
In-Reply-To: <553227.rc3897599483@nixpkgs.nixlore.dev>
References: <553227@nixpkgs.nixlore.dev> <553227.rc3897599483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553227#discussion_r3901333119
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vampire/package.nix b/pkgs/by-name/va/vampire/package.nix
> @@ -13,34 +13,55 @@
>        hash = "sha256-Bv7+0J7ilJNFM5feYJqDpYsOjj7h7t1Bx/4OIar43EI=";

Upstream fixes an old version of z3 with a submodule in their git repo. This is likely because new versions of z3 have been known to produce ABI/output changes that can break integration. Isabelle also has a fixed version of z3 because of this. Upstream doesn't recommend using z3 versions other than the one version they have vetted and confirmed, and it's better to pin that version to ensure compatibility, especially for model provers where things breaking can possibly cause false statements to be proven
