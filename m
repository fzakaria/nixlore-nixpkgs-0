From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishMinimal: rename to fish.minimal
Date: Wed, 15 Apr 2026 19:57:01 +0000
Message-ID: <510353.rc3089019397@nixpkgs.nixlore.dev>
In-Reply-To: <510353.rc3088983701@nixpkgs.nixlore.dev>
References: <510353@nixpkgs.nixlore.dev> <510353.rc3088983701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510353#discussion_r3089019397
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -386,6 +387,9 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    passthru = {
> +    minimal = fish.override {
> +      usePython = false;
> +    };

Hmm, probably needs a line in all-packages
