From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glyr: fix build
Date: Sat, 11 Oct 2025 08:23:41 +0000
Message-ID: <450785.rc2422607900@nixpkgs.nixlore.dev>
In-Reply-To: <450785.rc2422274120@nixpkgs.nixlore.dev>
References: <450785@nixpkgs.nixlore.dev> <450785.rc2422274120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450785#discussion_r2422607900
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glyr/package.nix b/pkgs/by-name/gl/glyr/package.nix
> @@ -30,6 +33,10 @@ stdenv.mkDerivation rec {
>      curl
>    ];
>  
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

Since the upstream package appears to be unmaintained, I believe it is pointless to attempt to fix it upstream, but I have created a corresponding patch.
