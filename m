From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtree: 1.13.3 -> 1.13.5, adopt
Date: Mon, 16 Feb 2026 01:47:52 +0000
Message-ID: <490848.rc2810349489@nixpkgs.nixlore.dev>
In-Reply-To: <490848.patch.f74f7b3d3ca4@nixpkgs.nixlore.dev>
References: <490848@nixpkgs.nixlore.dev> <490848.patch.f74f7b3d3ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490848#discussion_r2810349489
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtree/package.nix b/pkgs/by-name/gt/gtree/package.nix
> @@ -1,23 +1,23 @@
> [...]
> +  buildGo126Module,
>    fetchFromGitHub,
>    testers,
>    gtree,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGo126Module (finalAttrs: {

This needs a comment explaining why the pin is needed, per https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md?plain=1#L33.
