From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: 0.10.1 -> 0.10.1-unstable-2026-05-21
Date: Tue, 26 May 2026 22:37:07 +0000
Message-ID: <524592.rc3307262732@nixpkgs.nixlore.dev>
In-Reply-To: <524592@nixpkgs.nixlore.dev>
References: <524592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524592#discussion_r3307262732
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtpms/package.nix b/pkgs/by-name/li/libtpms/package.nix
> @@ -10,17 +10,15 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libtpms";
> -  version = "0.10.2";
> +  version = "0.11.0-unstable-2026-05-06";

strictly speaking, we still need to call it `0.10.2-unstable-...` because we do post last tagged release, even if it is supposed to be 0.11.
