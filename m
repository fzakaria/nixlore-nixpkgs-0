From: "gavink97" <gavink97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drafting-mono: init at 1.1-unstable-2024-06-04
Date: Fri, 29 Aug 2025 12:20:25 +0000
Message-ID: <438125.rc2310020582@nixpkgs.nixlore.dev>
In-Reply-To: <438125.rc2309962659@nixpkgs.nixlore.dev>
References: <438125@nixpkgs.nixlore.dev> <438125.rc2309962659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438125#discussion_r2310020582
X-GitHub-Login: gavink97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drafting-mono/package.nix b/pkgs/by-name/dr/drafting-mono/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "drafting-mono";
> +  version = "1.1";

I have a few other PRs open and it seems indestructible-type is fairly inconsistent with release tags so I'll go ahead and update the version number across all of those too.
