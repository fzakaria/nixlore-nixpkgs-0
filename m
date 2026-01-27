From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: kombuchaPatches: 80f87fd -> 05927db
Date: Tue, 27 Jan 2026 12:08:11 +0000
Message-ID: <484361.rc2731707208@nixpkgs.nixlore.dev>
In-Reply-To: <484361.patch.200c4b6d8668@nixpkgs.nixlore.dev>
References: <484361@nixpkgs.nixlore.dev> <484361.patch.200c4b6d8668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484361#discussion_r2731707208
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -30,9 +28,9 @@ let
> [...]
>      owner = "vinegarhq";
>      repo = "kombucha";
> -    rev = "80f87fdbaae2a42bd66e41319054798fdf30fbe6";
> -    hash = "sha256-ePBJj1YyHVdlDzyE6dLVl6FMImw3SJFw04vP2o1Tk6M=";
> -    meta.license = lib.licenses.unfree; # No license
> +    rev = "05927db95b427cc5e57856087325806cb20a0124";
> +    hash = "sha256-gyyf/TVKrc6/cGP9fNKr5+qMo7ucg8l/VIklhVP8kLg=";
> +    meta.license = lib.licenses.lgpl21; # No license

This license is deprecated, use `lgpl21Only`. Also remove the outdated comment
