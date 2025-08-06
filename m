From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Wed, 06 Aug 2025 10:47:03 +0000
Message-ID: <431307.rc2256760338@nixpkgs.nixlore.dev>
In-Reply-To: <431307.rc2255844814@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.rc2255844814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2256760338
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
> @@ -6,39 +6,32 @@
> [...]
> +  version = "13.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "flameshot-org";
>      repo = "flameshot";
> -    rev = "f4cde19c63473f8fadd448ad2056c22f0f847f34";
> -    hash = "sha256-B/piB8hcZR11vnzvue/1eR+SFviTSGJoek1w4abqsek=";
> +    rev = "24332cf77a9ae19bfe0096a025bf0638e9b54835";

Good point; I initially used that pin specifically because I thought it was the one that introduced the need to patch `CMakeLists.txt`, but turns out that was already the case for the release tag as well. I will get to this now.
