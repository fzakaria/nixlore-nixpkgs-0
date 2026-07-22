From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.7.37 -> 0.7.39
Date: Wed, 22 Jul 2026 19:55:21 +0000
Message-ID: <543929.rc3633367972@nixpkgs.nixlore.dev>
In-Reply-To: <543929.patch.a0bf208c7423@nixpkgs.nixlore.dev>
References: <543929@nixpkgs.nixlore.dev> <543929.patch.a0bf208c7423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543929#discussion_r3633367972
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsolv/package.nix b/pkgs/by-name/li/libsolv/package.nix
> @@ -19,24 +18,16 @@
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  version = "0.7.37";
> +  version = "0.7.38";

Any reason to bump to 0.7.38 instead of 0.7.39 which also include a bugfix?

https://github.com/openSUSE/libsolv/blob/0.7.39/NEWS
