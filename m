From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Wed, 18 Mar 2026 22:14:20 +0000
Message-ID: <492341.rc2956527947@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2941223493@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2941223493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2956527947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliairplay/package.nix b/pkgs/by-name/cl/cliairplay/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pkg-config,
> +  stdenv,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "cliairplay";
> +  version = "0-unstable-2025-12-30";

Good spot, I'll take that :)
