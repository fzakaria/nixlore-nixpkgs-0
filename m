From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jules: init at 0.1.42
Date: Wed, 07 Jan 2026 09:47:56 +0000
Message-ID: <477266.rc2667744716@nixpkgs.nixlore.dev>
In-Reply-To: <477266.patch.833844aab2b4@nixpkgs.nixlore.dev>
References: <477266@nixpkgs.nixlore.dev> <477266.patch.833844aab2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477266#discussion_r2667744716
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jules/package.nix b/pkgs/by-name/ju/jules/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://registry.npmjs.org/@google/jules/-/jules-${version}.tgz";
> +    hash = "sha256-EPOcnUChxdWtDvXqHPd2k9hkeNOA0SB9SH7yP+mMLoQ=";
> +  };
> +
> +  postPatch = ''

What's the point of this? It doesn't actually build anything, right?
