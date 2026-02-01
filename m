From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intune-portal: 1.2508.17-noble -> 1.2511.7-noble
Date: Sun, 01 Feb 2026 19:38:49 +0000
Message-ID: <465456.rc2751857374@nixpkgs.nixlore.dev>
In-Reply-To: <465456.rc2738862463@nixpkgs.nixlore.dev>
References: <465456@nixpkgs.nixlore.dev> <465456.rc2738862463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465456#discussion_r2751857374
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
> @@ -30,11 +29,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "intune-portal";
> -  version = "1.2508.17-noble";
> +  version = "1.2511.7-noble";

Yeah, deferring that upgrade is fine by me.

I also have a PR to migrate to the newer `microsoft-identity-broker`: https://github.com/NixOS/nixpkgs/pull/484880
