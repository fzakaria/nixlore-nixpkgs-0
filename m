From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karabiner-dk: 6.6.0 -> 6.12.0
Date: Mon, 06 Apr 2026 04:03:16 +0000
Message-ID: <470906.rc3037859040@nixpkgs.nixlore.dev>
In-Reply-To: <470906.patch.363275535e26@nixpkgs.nixlore.dev>
References: <470906@nixpkgs.nixlore.dev> <470906.patch.363275535e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470906#discussion_r3037859040
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-dk/package.nix b/pkgs/by-name/ka/karabiner-dk/package.nix
> @@ -12,14 +12,14 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "karabiner-dk";
> -  sourceVersion = "6.6.0";
> +  sourceVersion = "6.12.0";
>    version = lib.defaultTo finalAttrs.sourceVersion driver-version;

The PR description currently mentions "6.7.0" while the actual change updates karabiner-dk from 6.6.0 to 6.12.0. Please update the PR description to match the new version (and ideally link/summarize the upstream changelog for 6.6.0 -> 6.12.0).
