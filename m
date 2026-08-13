From: "ad-si" <ad-si@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Thu, 13 Aug 2026 20:12:45 +0000
Message-ID: <542702.rc3778758657@nixpkgs.nixlore.dev>
In-Reply-To: <542702.rc3777657732@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev> <542702.rc3777657732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#discussion_r3778758657
X-GitHub-Login: ad-si
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  rustPlatform,
> +  fetchCrate,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "woxi";
> +  version = "0.2.0";

Bumped the version and added @Dietr1ch as a co-maintainer.
