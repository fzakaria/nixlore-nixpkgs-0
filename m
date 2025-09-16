From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvswitch: split out lib, dev, tools to reduce closure size
Date: Tue, 16 Sep 2025 17:37:33 +0000
Message-ID: <443500.rc2353204538@nixpkgs.nixlore.dev>
In-Reply-To: <443500.rc2353125871@nixpkgs.nixlore.dev>
References: <443500@nixpkgs.nixlore.dev> <443500.rc2353125871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443500#discussion_r2353204538
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
> @@ -41,7 +41,10 @@ stdenv.mkDerivation rec {
>  
>    outputs = [
>      "out"
> +    "dev"
> +    "lib"
>      "man"
> +    "tools"

ah, this way. i guess you're good now. i'm just used to the way "bin" is used (which normally contains all the executables)
