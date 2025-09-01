From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perf: clean up, fix compliance issue
Date: Mon, 01 Sep 2025 17:24:01 +0000
Message-ID: <439229.rc2314383746@nixpkgs.nixlore.dev>
In-Reply-To: <439229.rc2314260465@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev> <439229.rc2314260465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229#discussion_r2314383746
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
> @@ -57,43 +55,28 @@ in
>  
>  stdenv.mkDerivation {
>    pname = "perf-linux";
> -  inherit (kernel) version src;
> +  inherit (linuxHeaders) version src;

But that goes through staging, and it doesn't seem worth it? idk
