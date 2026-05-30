From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Sat, 30 May 2026 14:41:16 +0000
Message-ID: <444673.rc3328884701@nixpkgs.nixlore.dev>
In-Reply-To: <444673.rc3327323136@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev> <444673.rc3327323136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#discussion_r3328884701
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq-abort/default.nix b/pkgs/development/python-modules/dramatiq-abort/default.nix
> @@ -23,8 +24,12 @@ buildPythonPackage rec {
>    };
>  
>    patches = [
> -    # https://github.com/Flared/dramatiq-abort/pull/38
> -    ./dramatiq-2.0-stub-broker-fail-fast.patch
> +    # https://github.com/Flared/dramatiq-abort/issues/37
> +    (fetchpatch2 {

Sorry to have said that! I was not aware enough of the process of patches
