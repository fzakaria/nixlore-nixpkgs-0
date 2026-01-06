From: "Kyubai" <Kyubai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Tue, 06 Jan 2026 00:34:26 +0000
Message-ID: <456982.rc2663185994@nixpkgs.nixlore.dev>
In-Reply-To: <456982.rc2655641267@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.rc2655641267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r2663185994
X-GitHub-Login: Kyubai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfir_ntfs/package.nix b/pkgs/by-name/df/dfir_ntfs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +        inherit src;
> +      }
> +      ''
> +        unpackPhase
> +        cd source
> +        pytest -vv | tee result.log
> +        mkdir -p $out
> +        cp result.log $out/

this is fine for me. Is output for test cases generally not echoed to a file and just printed to STDOUT?
