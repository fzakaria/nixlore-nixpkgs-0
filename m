From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grafana: 13.1.6 -> 13.2.3
Date: Sun, 04 Oct 2026 13:29:19 +0000
Message-ID: <569875.rc4177846810@nixpkgs.nixlore.dev>
In-Reply-To: <569875.patch.63c07963fbb3@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev> <569875.patch.63c07963fbb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875#discussion_r4177846810
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
> @@ -75,6 +76,7 @@ buildGoModule (finalAttrs: {
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
>    nativeBuildInputs = [
> +    breakpointHook

Left over.
