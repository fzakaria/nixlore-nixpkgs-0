From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niimblue: init at 0-unstable-2026-05-04
Date: Wed, 06 May 2026 23:28:00 +0000
Message-ID: <511882.rc3198111670@nixpkgs.nixlore.dev>
In-Reply-To: <511882.patch.ecf4b2b14b0d@nixpkgs.nixlore.dev>
References: <511882@nixpkgs.nixlore.dev> <511882.patch.ecf4b2b14b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511882#discussion_r3198111670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niimblue/package.nix b/pkgs/by-name/ni/niimblue/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "MultiMote";
> +    repo = "niimblue";
> +    rev = "f2018dfa8c4f3190ce2c312a93fc85933624b44a";
> +    hash = "sha256-M7/mfsaRNTzEWpNFsJuBVSwnWlcBjwXxB2nrZbv7uRI=";
> +  };
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

Can't we use this one https://github.com/MultiMote/niimblue/blob/main/package-lock.json ?
