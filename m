From: "AdrienCos" <AdrienCos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luciole: init at 2026-01-19
Date: Mon, 13 Jul 2026 15:09:52 +0000
Message-ID: <479390.rc3571779481@nixpkgs.nixlore.dev>
In-Reply-To: <479390.rc2704430974@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev> <479390.rc2704430974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390#discussion_r3571779481
X-GitHub-Login: AdrienCos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "luciole";
> +  version = "1.0";

Hi @lafrenierejm, I've heard back from upstream, and they have no plan for to support versioned download URLs. They have told me that they may use a `v2` in the URL if they ever release an update to the fontface files, but that's pretty much it.

I'm OK with just closing this PR, as I have moved on to other fonts instead
