From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osrm-backend: 26.4.0 -> 26.5.0
Date: Fri, 08 May 2026 12:15:29 +0000
Message-ID: <511163.rc3208568197@nixpkgs.nixlore.dev>
In-Reply-To: <511163.rc3208388634@nixpkgs.nixlore.dev>
References: <511163@nixpkgs.nixlore.dev> <511163.rc3208388634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511163#discussion_r3208568197
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osrm-backend/package.nix b/pkgs/by-name/os/osrm-backend/package.nix
> @@ -37,16 +48,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # Needed with GCC 12
> -    "-Wno-error=uninitialized"
> -    # Needed with GCC 14
> -    "-Wno-error=maybe-uninitialized"
> +    # # Needed with GCC 12
> +    # "-Wno-error=uninitialized"
> +    # # Needed with GCC 14
> +    # "-Wno-error=maybe-uninitialized"

Oops, I forgot about this PR. I'll turn this to draft for now.
