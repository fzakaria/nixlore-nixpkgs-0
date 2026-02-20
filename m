From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update gomuks-web (0.2025.11-unstable-2025-11-01 -> 0.2602.0)
Date: Fri, 20 Feb 2026 21:56:33 +0000
Message-ID: <492524.rc2835252612@nixpkgs.nixlore.dev>
In-Reply-To: <492524.patch.4440d8c9d232@nixpkgs.nixlore.dev>
References: <492524@nixpkgs.nixlore.dev> <492524.patch.4440d8c9d232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492524#discussion_r2835252612
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -6,57 +6,73 @@
> [...]
> +        repo = "gomuks";
> +        inherit rev;
> +        hash = "sha256-IpxTlirZCXjUHaZbvDew3WWlt0kuKffJQ4BFix2iQjg=";
> +      };
> +      patches = [
> +        # required patch to use libheif instead of goheif which won't build
> +        (fetchpatch {
> +          url = "https://github.com/gomuks/gomuks/compare/7602580d566e...c794a3e9034d.patch";

No need to make this patch in diff format. Just use the commit.
the new url is https://github.com/gomuks/gomuks/commit/c794a3e9034d76dc1a8c1598f1ff957ecda9e22d.patch
