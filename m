From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 11:36:30 +0000
Message-ID: <506150.rc3032534170@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3032469788@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3032469788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032534170
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +            lib.makeLibraryPath [
> +              stdenv.cc.cc
> +              pam
> +              openssl
> +              zlib
> +            ]
> +          }"
> +      ''}

UPD: the latest implementation is more compact (although I'm not sure what's better)
