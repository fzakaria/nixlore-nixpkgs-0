From: "moiesq" <moiesq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 25 Apr 2026 15:12:40 +0000
Message-ID: <510274.rc3142149187@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3142149187
X-GitHub-Login: moiesq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,144 +1,146 @@
> [...]
> +      inherit (finalAttrs)
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      fetcherVersion = 3;
> +      hash = "sha256-l7vQnLsroPCbbYWOdj+w9+1FegVCjdojGM8C5gOO9c8=";

Would it be possible to reuse `pnpmHash` here if it is inherited on line 32?
