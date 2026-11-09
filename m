From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lito: init at 0.8.8
Date: Mon, 09 Nov 2026 20:24:22 +0000
Message-ID: <585553.rc4517569700@nixpkgs.nixlore.dev>
In-Reply-To: <585553.rc4517548796@nixpkgs.nixlore.dev>
References: <585553@nixpkgs.nixlore.dev> <585553.rc4517548796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585553#discussion_r4517569700
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lito/package.nix b/pkgs/by-name/li/lito/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +        "${lib.getDev llvmPackages.libcxx}/include"
> +        "${lib.getDev glibc}/include"
> +      ]
> +    ))
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_RSTD" "${rstd}")
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LUATO" "${luato}")
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LICRYPTO" "${licrypto}")
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZSTD" "${zstdSrc}")

and to upper or the nix equivalent to get the correct cmake flag
