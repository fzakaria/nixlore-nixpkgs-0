From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neothesia:0.3.1 -> 0.4.0, fix tests, modernize derivation
Date: Fri, 03 Apr 2026 17:01:30 +0000
Message-ID: <496921.rc3033596564@nixpkgs.nixlore.dev>
In-Reply-To: <496921.patch.58aaf4cf07b2@nixpkgs.nixlore.dev>
References: <496921@nixpkgs.nixlore.dev> <496921.patch.58aaf4cf07b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496921#discussion_r3033596564
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
> @@ -14,20 +14,20 @@
> [...]
>    };
> -in
> -rustPlatform.buildRustPackage {
> -  pname = "neothesia";
>  
> -  inherit src version;
> +  patches = [
> +    ./neothesia-fix-edge-case-test.patch

Can we upstream this patch?
