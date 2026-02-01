From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intune-portal: 1.2508.17-noble -> 1.2511.7-noble
Date: Sun, 01 Feb 2026 02:13:36 +0000
Message-ID: <465456.rc2750404308@nixpkgs.nixlore.dev>
In-Reply-To: <465456.rc2738862463@nixpkgs.nixlore.dev>
References: <465456@nixpkgs.nixlore.dev> <465456.rc2738862463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465456#discussion_r2750404308
X-GitHub-Login: kahlstrm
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

I am not 100% confident on this package working without thorough testing, which is quite manual at the moment (proper testing requires an MDM fully setup and working to test that one can get their device into a "compliant" status) and quite a bit of "works on my machine". Hence I'd be more confident in getting this `1.2511.7-noble` merged as this has been confirmed working by me and @jcdickinson at least (I think his message has a version number typo :thinking: ).

I can file a follow up PR at some point when I have time to do proper testing on the `1.2511.11-noble`. I'm also hoping with that we could migrate to the newer `microsoft-identity-broker` that is not based on Java 11, but all of this requires extended testing and effort.
