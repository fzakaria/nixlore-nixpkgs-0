From: "Kyubai" <Kyubai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Wed, 30 Sep 2026 13:20:05 +0000
Message-ID: <456982.rc4145019640@nixpkgs.nixlore.dev>
In-Reply-To: <456982.rc4143203989@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.rc4143203989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4145019640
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

I don't mind using pytestCheckHook, just didn't know about it at the time.

I'm currently not at home, but I could take a look in about 20 days.
