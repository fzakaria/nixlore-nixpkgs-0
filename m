From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrunfw: 4.9.0 -> 4.10.0, libkrun: 1.11.2 -> 1.15.1, krunvm: 0.2.3 -> 0.2.4
Date: Mon, 01 Sep 2025 19:34:38 +0000
Message-ID: <439301.rc2314502916@nixpkgs.nixlore.dev>
In-Reply-To: <439301.patch.d442cbb80bf2@nixpkgs.nixlore.dev>
References: <439301@nixpkgs.nixlore.dev> <439301.patch.d442cbb80bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439301#discussion_r2314502916
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
> @@ -38,15 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit (finalAttrs) src;
> -    hash = "sha256-bcHy8AfO9nzSZKoFlEpPKvwupt3eMb+A2rHDaUzO3/U=";
> +    hash = "sha256-dK3V7HCCvTqmQhB5Op2zmBPa9FO3h9gednU9tpQk+1U=";
>    };
>  
>    # Make sure libkrunfw can be found by dlopen()
>    # FIXME: This wasn't needed previously. What changed?

Can you remove this FIXME too? Sorry, I forgot to do it in my PR. What changed is the build system, the fact we have to add those flags is not actually unexpected 😅
