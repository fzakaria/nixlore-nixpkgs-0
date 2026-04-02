From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 02 Apr 2026 19:54:17 +0000
Message-ID: <501334.rc3030037138@nixpkgs.nixlore.dev>
In-Reply-To: <501334.rc3029587880@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.rc3029587880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r3030037138
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -49,17 +63,25 @@ stdenv.mkDerivation rec {
>  
>    outputs = [
>      "out"
> +    "bin"

Great point.
