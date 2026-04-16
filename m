From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Thu, 16 Apr 2026 23:56:25 +0000
Message-ID: <504779.rc3097074137@nixpkgs.nixlore.dev>
In-Reply-To: <504779.rc3096994220@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.rc3096994220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3097074137
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,224 @@
> [...]
> +    sourceRoot = "${src.name}/app";
> +
> +    npmDepsHash = "sha256-FcV2ORs96Rj/OyCbBCBo/ZmcwvjDLPKkn0i4m+0gXIE=";
> +
> +    env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +
> +    postPatch = ''
> +      chmod u+w ..

I'm not sure what you're talking about. From what I can tell, the only writability option is makeCacheWritable but it only affects the npm cache directory, not the source/parent directory..
