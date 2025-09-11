From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Thu, 11 Sep 2025 17:52:18 +0000
Message-ID: <439723.rc2341925174@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.c8757324a48e@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.c8757324a48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2341925174
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/super-collections/default.nix b/pkgs/development/python-modules/super-collections/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "super-collections";
> +    tag = "v${version}";
> +    hash = "sha256-6Pvw+xJl9p8pKvVJL5Pt5fsuW7wgk/rbNGdnl87velw=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/fralau/super-collections/commit/26ec50de83bd6286aabc75a352ada597fe0da7dd.patch?full_index=1";

```suggestion
      url = "https://github.com/fralau/super-collections/commit/26ec50de83bd6286aabc75a352ada597fe0da7dd.patch";
```
That's only needed for `fetchpatch2`.
Please also link to https://github.com/fralau/super-collections/pull/8 in a comment.
