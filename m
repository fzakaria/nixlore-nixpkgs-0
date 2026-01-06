From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.22.3 -> 1.22.4
Date: Tue, 06 Jan 2026 21:47:27 +0000
Message-ID: <477309.rc2666399858@nixpkgs.nixlore.dev>
In-Reply-To: <477309.rc2663244141@nixpkgs.nixlore.dev>
References: <477309@nixpkgs.nixlore.dev> <477309.rc2663244141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477309#discussion_r2666399858
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/ed/package.nix b/pkgs/by-name/ed/ed/package.nix
> @@ -14,11 +14,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "ed";
> -  version = "1.22.3"; # Check if Darwin tests were fixed before updating.
> +  version = "1.22.4"; # Check if Darwin tests were fixed before updating.

They were indeed fixed.
