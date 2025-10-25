From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Sat, 25 Oct 2025 21:18:36 +0000
Message-ID: <452792.rc2463040864@nixpkgs.nixlore.dev>
In-Reply-To: <452792.rc2462784196@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev> <452792.rc2462784196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#discussion_r2463040864
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
> @@ -1,109 +1,252 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
> -  # Needed exactly 5.4.4 for patch to work
> -  lua = fetchurl {
> -    url = "https://github.com/lua/lua/archive/refs/tags/v5.4.4.tar.gz";
> -    hash = "sha256-L/ibvqIqfIuRDWsAb1ukVZ7c9GiiVTfO35mI7ZD2tFA=";
> +  aws-sdk-cpp-1-11-162 = fetchFromGitHub {

No, because it patches the AWS SDK and the patch doesn't apply against the in-tree version now, much less in the future.
