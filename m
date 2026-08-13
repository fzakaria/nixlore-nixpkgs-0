From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Thu, 13 Aug 2026 17:34:36 +0000
Message-ID: <542702.rc3777657732@nixpkgs.nixlore.dev>
In-Reply-To: <542702.patch.0aaabe42e950@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev> <542702.patch.0aaabe42e950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#discussion_r3777657732
X-GitHub-Login: Dietr1ch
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

Is this stale? [0.3](https://github.com/ad-si/Woxi/releases/tag/v0.3.0) is out.

I was thinking about bumping my PR to `0.3.0` the day I got notified of the release, but got bitter about the lack of review progress and didn't
