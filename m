From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniri: add package
Date: Tue, 02 Jun 2026 17:56:50 +0000
Message-ID: <520461.rc3343342417@nixpkgs.nixlore.dev>
In-Reply-To: <520461.patch.355c11b8ae45@nixpkgs.nixlore.dev>
References: <520461@nixpkgs.nixlore.dev> <520461.patch.355c11b8ae45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520461#discussion_r3343342417
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oniri/package.nix b/pkgs/by-name/on/oniri/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "oniri";
> +  version = "1.2.1";
> +  rev = "v${finalAttrs.version}";
> +  __structuredAttrs = true;
> +  srcHash = "sha256-ficdMooufOXx2mUOGzn1R9YoxvySs4Tz9s0DMZ5crUM=";

Why not just put these into `fetchFromGitHub`'s arg?
