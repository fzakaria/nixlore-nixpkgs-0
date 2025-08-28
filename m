From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hurl 6.1.1 -> 7.0.0
Date: Thu, 28 Aug 2025 09:28:43 +0000
Message-ID: <436071.rc2306821715@nixpkgs.nixlore.dev>
In-Reply-To: <436071.patch.b7d373684543@nixpkgs.nixlore.dev>
References: <436071@nixpkgs.nixlore.dev> <436071.patch.b7d373684543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436071#discussion_r2306821715
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
> @@ -9,34 +9,29 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-WyNActmsHpr5fgN1a3X9ApEACWFVJMVoi4fBvKhGgZ0=";
> -
> -  patches = [
> -    # Fix build with libxml-2.14, remove after next hurl release
> -    # https://github.com/Orange-OpenSource/hurl/pull/3977
> -    (fetchpatch2 {

Now that the only use site of `fetchpatch2` is removed, it should be removed from the function arguments.
