From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-gonest: init at 0-unstable-2025-12-17
Date: Sun, 31 May 2026 13:59:07 +0000
Message-ID: <505796.rc3330321010@nixpkgs.nixlore.dev>
In-Reply-To: <505796.rc3329910185@nixpkgs.nixlore.dev>
References: <505796@nixpkgs.nixlore.dev> <505796.rc3329910185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505796#discussion_r3330321010
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-gonest/package.nix b/pkgs/by-name/gh/gh-gonest/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # because they've set `programs.gh.package` in Home Manager), then that gets
> +  # picked up first.
> +  postFixup =
> +    let
> +      pathPkgs = [
> +        gh
> +        jq
> +      ];

Makes sense! I've just pushed a new commit that makes that change.
