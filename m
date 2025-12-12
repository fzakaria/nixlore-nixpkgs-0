From: "loucass003" <loucass003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimevr: 0.17.0 -> 18.1.0
Date: Fri, 12 Dec 2025 15:41:14 +0000
Message-ID: <470100.rc2614670965@nixpkgs.nixlore.dev>
In-Reply-To: <470100.rc2614636945@nixpkgs.nixlore.dev>
References: <470100@nixpkgs.nixlore.dev> <470100.rc2614636945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470100#discussion_r2614670965
X-GitHub-Login: loucass003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
> @@ -145,6 +145,7 @@ rustPlatform.buildRustPackage rec {
>      maintainers = with lib.maintainers; [
>        gale-username
>        imurx
> +      loucass003
>      ];
>      platforms = with lib.platforms; darwin ++ linux;
>      broken = stdenv.hostPlatform.isDarwin;

hmm sadly i cant test it. And we really don't support it much in our internal testings at slimevr either.
