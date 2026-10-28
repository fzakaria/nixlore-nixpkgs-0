From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: modernize and adopt
Date: Wed, 28 Oct 2026 21:18:54 +0000
Message-ID: <577731.rc4406193220@nixpkgs.nixlore.dev>
In-Reply-To: <577731.rc4406052492@nixpkgs.nixlore.dev>
References: <577731@nixpkgs.nixlore.dev> <577731.rc4406052492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577731#discussion_r4406193220
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -21,22 +21,28 @@
>    memcached,
>    iana-etc,
>    nix-update-script,
> -}:
>  
> -stdenv.mkDerivation rec {
> +  doCheck ? true,

Now that I think about it again, is the doCheck also included in the finalAttrs? Then I can just use that instead.
