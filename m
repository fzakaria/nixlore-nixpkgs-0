From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircd-hybrid: 8.2.46 -> 8.2.47
Date: Fri, 01 May 2026 21:16:49 +0000
Message-ID: <511641.rc3175257614@nixpkgs.nixlore.dev>
In-Reply-To: <511641.patch.a7b486be9b08@nixpkgs.nixlore.dev>
References: <511641@nixpkgs.nixlore.dev> <511641.patch.a7b486be9b08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511641#discussion_r3175257614
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ircd-hybrid/package.nix b/pkgs/by-name/ir/ircd-hybrid/package.nix
> @@ -1,22 +1,26 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/ircd-hybrid/ircd-hybrid-${finalAttrs.version}.tgz";
> -    sha256 = "sha256-pdXI8YiPqC+97XoxNFb1plm4cfLOB+b/getajXPzx0s=";
> +  src = fetchFromGitHub {
> +    owner = "ircd-hybrid";
> +    repo = "ircd-hybrid";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-5f78DK3zqGnKMsnJOBa4IqE7jEIVdzfKOsAEZIAsgFU=";

```suggestion
    sha256 = "sha256-A6YWKtwqCWfP3fvuSxXFer21T+RMOfR+OhKiYbQpUao=";
```

Updating the version also requires updating the hash.
