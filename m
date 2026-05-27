From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: 0.10.1 -> 0.10.1-unstable-2026-05-21
Date: Wed, 27 May 2026 06:25:57 +0000
Message-ID: <524592.rc3308858532@nixpkgs.nixlore.dev>
In-Reply-To: <524592.patch.b5ea1ced768b@nixpkgs.nixlore.dev>
References: <524592@nixpkgs.nixlore.dev> <524592.patch.b5ea1ced768b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524592#discussion_r3308858532
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
> @@ -27,23 +27,15 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "swtpm";
> -  version = "0.10.1";
> +  version = "0.10.1-unstable-2026-05-21"; # fuse3 support, switch to openssl, but does not yet require libtpms >= 0.11

Comment is no longer accurate.
```suggestion
  version = "0.10.1-unstable-2026-05-21"; # fuse3 support, switch to openssl
```

Maybe also note our unstable `libtpms` is basically `0.11` here.
