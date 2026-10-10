From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] codechecker: 6.28.0 -> 6.28.3
Date: Sat, 10 Oct 2026 23:10:37 +0000
Message-ID: <572554.rc4239535964@nixpkgs.nixlore.dev>
In-Reply-To: <572554.rc4239113424@nixpkgs.nixlore.dev>
References: <572554@nixpkgs.nixlore.dev> <572554.rc4239113424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572554#discussion_r4239535964
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
> @@ -14,17 +15,24 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-wxV+/hzsk7RrzWTXNz5HyweYdFFI1upNS508QRPCefo=";
> +    hash = "sha256-fEAKmvNUHNsa9p2zoHfgoVO+9qGLebvry03PAm3QgTA=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Done.
