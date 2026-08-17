From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: 4.4.2 -> 5.0.0-beta.4
Date: Mon, 17 Aug 2026 16:21:20 +0000
Message-ID: <549738.rc3797175085@nixpkgs.nixlore.dev>
In-Reply-To: <549738.patch.0e0187b7784b@nixpkgs.nixlore.dev>
References: <549738@nixpkgs.nixlore.dev> <549738.patch.0e0187b7784b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549738#discussion_r3797175085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -1,142 +1,208 @@
> [...]
> +  # these sources are generated using the generate-deps.py script, needed to set cmake's
> +  # FetchContent source dirs to the expected commits
>  
> -  cryptopp-src = fetchgit {
> -    url = "https://github.com/weidai11/cryptopp.git";
> -    tag = "CRYPTOPP_8_9_0";
> -    hash = "sha256-HV+afSFkiXdy840JbHBTR8lLL0GMwsN3QdwaoQmicpQ=";
> +  bufferstream-src = fetchgit {

Why are we vendoring so much and not using system packages?
