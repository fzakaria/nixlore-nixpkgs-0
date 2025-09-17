From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Wed, 17 Sep 2025 07:47:08 +0000
Message-ID: <441043.rc2354630829@nixpkgs.nixlore.dev>
In-Reply-To: <441043.rc2353048386@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev> <441043.rc2353048386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#discussion_r2354630829
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -25,7 +27,8 @@ clangStdenv.mkDerivation (finalAttrs: {
>      automake
>      autogen
>      autoconf
> -  ];
> +  ]
> +  ++ lib.optional openSslSupport openssl;

Yes, my thought is to do that in a future PR as this one has a few issues to be resolved before 1.4.1 would be available
