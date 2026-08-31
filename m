From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.12.1 -> 0.12.8
Date: Mon, 31 Aug 2026 15:44:08 +0000
Message-ID: <557495.rc3896021804@nixpkgs.nixlore.dev>
In-Reply-To: <557495.rc3886112698@nixpkgs.nixlore.dev>
References: <557495@nixpkgs.nixlore.dev> <557495.rc3886112698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557495#discussion_r3896021804
X-GitHub-Login: eljamm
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

I've encountered the pnpm hash conflict issue with another project today. I suspect it may be a networking issue from my side. To work around this and test readest, I built it through `nixpkgs-review-gha` and used the cached artifact.
