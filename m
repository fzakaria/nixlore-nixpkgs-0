From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vinegar: 1.8.1 -> 1.9.3
Date: Fri, 09 Jan 2026 19:12:28 +0000
Message-ID: <478101.rc2677339623@nixpkgs.nixlore.dev>
In-Reply-To: <478101.rc2677267369@nixpkgs.nixlore.dev>
References: <478101@nixpkgs.nixlore.dev> <478101.rc2677267369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478101#discussion_r2677339623
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -24,16 +23,26 @@
> [...]
> +  # Based on wine 10.20
> +  kombuchaPatches = fetchFromGitHub {
> +    name = "kombucha";
> +    owner = "vinegarhq";
> +    repo = "kombucha";
> +    rev = "80f87fdbaae2a42bd66e41319054798fdf30fbe6";
> +    hash = "sha256-ePBJj1YyHVdlDzyE6dLVl6FMImw3SJFw04vP2o1Tk6M=";
> +    meta.license = lib.licenses.unfree; # No license

I just searched for "no license nixpkgs" and that's what is needed to do when there is no license, but it makes sense, since without a license you cannot grant that it is free software
