From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] codechecker: 6.28.0 -> 6.28.3
Date: Sat, 10 Oct 2026 20:19:01 +0000
Message-ID: <572554.rc4239075126@nixpkgs.nixlore.dev>
In-Reply-To: <572554.rc4238834229@nixpkgs.nixlore.dev>
References: <572554@nixpkgs.nixlore.dev> <572554.rc4238834229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572554#discussion_r4239075126
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
> @@ -14,15 +14,15 @@
> [...]
>    strictDeps = true;
>    __structuredAttrs = true;
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-wxV+/hzsk7RrzWTXNz5HyweYdFFI1upNS508QRPCefo=";
> +    hash = "sha256-fEAKmvNUHNsa9p2zoHfgoVO+9qGLebvry03PAm3QgTA=";
>    };

Smart! Tested it and it works!
