From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] casacore: init at 3.7.1
Date: Thu, 13 Nov 2025 22:05:14 +0000
Message-ID: <459919.rc2525080216@nixpkgs.nixlore.dev>
In-Reply-To: <459919.patch.c9132b30fdbe@nixpkgs.nixlore.dev>
References: <459919@nixpkgs.nixlore.dev> <459919.patch.c9132b30fdbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459919#discussion_r2525080216
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casacore/package.nix b/pkgs/by-name/ca/casacore/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  version = "3.7.1";
> +  src = fetchFromGitHub {
> +    owner = "casacore";
> +    repo = "casacore";
> +    tag = "v${version}";
> +    hash = "sha256-6zgTSGNKp2hHsh3GFl+o6ElavSNYnQvLsfb1xUrgNZI=";
> +  };
> +

`strictDeps = true;`
