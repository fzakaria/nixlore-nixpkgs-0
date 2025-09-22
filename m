From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 18:06:59 +0000
Message-ID: <444470.rc2369695186@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.a91a232d1077@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.a91a232d1077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369695186
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "cocom";
> +  version = "0.996";
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/cocom/git";
> +    sha256 = "sha256-utLafkznMC4LrZgF6vKehtIGMwNMwLP9M9Nwu/RyWio=";
> +    rev = "64ee80224aa13f9944d439f3f90862ca76158705";
> +  };

Any reason to not use the new upstream location at https://github.com/dino-lang/dino?
