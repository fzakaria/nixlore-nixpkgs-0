From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statix: 0-unstable-2026-05-14 -> 0.5.8-unstable-2026-06-13
Date: Wed, 27 May 2026 06:07:12 +0000
Message-ID: <524695.rc3308782740@nixpkgs.nixlore.dev>
In-Reply-To: <524695.patch.42e134272909@nixpkgs.nixlore.dev>
References: <524695@nixpkgs.nixlore.dev> <524695.patch.42e134272909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524695#discussion_r3308782740
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
> @@ -8,16 +8,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "statix";
> -  version = "0-unstable-2026-05-14";
> +  version = "0.5.8-unstable-2026-05-26";

Is this due to #454333? Doesn't look like this should happen.
