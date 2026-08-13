From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Thu, 13 Aug 2026 17:39:24 +0000
Message-ID: <542702.rc3777691420@nixpkgs.nixlore.dev>
In-Reply-To: <542702.rc3777657732@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev> <542702.rc3777657732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#discussion_r3777691420
X-GitHub-Login: coolcuber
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

It's not a bad idea to upgrade it.  Since you're so interested, I'm sure @ad-si wouldn't mind adding you as a co-maintainer of this package as well :).  Once you guys do the version bump, I'll try to look into getting more reviewers (maybe even a committer) to look at this PR.
