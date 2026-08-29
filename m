From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.12.1 -> 0.12.8
Date: Sat, 29 Aug 2026 16:18:30 +0000
Message-ID: <557495.rc3887062874@nixpkgs.nixlore.dev>
In-Reply-To: <557495.rc3886112698@nixpkgs.nixlore.dev>
References: <557495@nixpkgs.nixlore.dev> <557495.rc3886112698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557495#discussion_r3887062874
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_11;
>      fetcherVersion = 4;
> -    hash = "sha256-MTB3PWV0PP0yJ9tJFgtV1TBm1E06Sa/ZfsCSQHCHSss=";
> +    hash = "sha256-zEq7gAPixg8P9DeRtEKS0rCVlphJfBSVl7LOvvAQj+g=";

Hm, I am still getting the one I pushed. What do we do about this? Should I try to build with the one you got in the error message?
