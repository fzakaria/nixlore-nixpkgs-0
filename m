From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 02 Apr 2026 19:11:19 +0000
Message-ID: <501334.rc3029849823@nixpkgs.nixlore.dev>
In-Reply-To: <501334.rc3029587880@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.rc3029587880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r3029849823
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

Ok I just checked and at least RHEL is combining these into the same output. That's a good enough reason for me. I'll take your suggestion.
