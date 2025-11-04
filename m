From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Tue, 04 Nov 2025 21:49:05 +0000
Message-ID: <457950.rc2492138054@nixpkgs.nixlore.dev>
In-Reply-To: <457950.rc2492130091@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev> <457950.rc2492130091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#discussion_r2492138054
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headson/package.nix b/pkgs/by-name/he/headson/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "headson";
> +  version = "0.6.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "kantord";
> +    repo = "headson";
> +    #tag = "v${finalAttrs.version}";
> +    rev = "34dfc6c27a6ca17dfdf5ab69d663500c9398a123";

I'm still testing things out, will do the cleanup later.  I need to see the result from `nixpkgs-review-gha` because I don't have a darwin machine.
