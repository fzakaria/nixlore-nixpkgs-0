From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multivnc: fix build failure; fix semver
Date: Sat, 04 Apr 2026 01:31:55 +0000
Message-ID: <506445.rc3034915756@nixpkgs.nixlore.dev>
In-Reply-To: <506445.rc3034837994@nixpkgs.nixlore.dev>
References: <506445@nixpkgs.nixlore.dev> <506445.rc3034837994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506445#discussion_r3034915756
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
> @@ -34,13 +34,12 @@ let
> [...]
> -    patches = [ ];
>    };
>  
>  in
>  stdenv.mkDerivation {
>    pname = "MultiVNC";
> -  version = "2.8.1";
> +  version = "0.6.0";

My preference as package maintainer would be to do `0.6.0-2024-10-20`. I don't think there's a point in taking this issue upstream unless this sort of thing keeps happening.
