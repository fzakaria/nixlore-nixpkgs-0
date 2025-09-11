From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Thu, 11 Sep 2025 21:58:02 +0000
Message-ID: <439723.rc2342427846@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.c8757324a48e@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.c8757324a48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2342427846
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/super-collections/default.nix b/pkgs/development/python-modules/super-collections/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-6Pvw+xJl9p8pKvVJL5Pt5fsuW7wgk/rbNGdnl87velw=";
> +  };
> +
> +  patches = [
> +    # https://github.com/fralau/super-collections/pull/8
> +    # fixed e2e test in mkdcos-macros-plugin
> +    (fetchpatch {
> +      url = "https://github.com/fralau/super-collections/commit/26ec50de83bd6286aabc75a352ada597fe0da7dd.patch";

```suggestion
      url = "https://github.com/fralau/super-collections/commit/123b996afd95b432366a62dceabc6b6005dae981.patch";
```
but actually we can just wait for upstream to release a new version: https://github.com/fralau/super-collections/issues/9#issuecomment-3282413249
