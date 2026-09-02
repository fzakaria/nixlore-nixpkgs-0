From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Wed, 02 Sep 2026 12:07:03 +0000
Message-ID: <552696.rc3913884950@nixpkgs.nixlore.dev>
In-Reply-To: <552696.rc3908523228@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev> <552696.rc3908523228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#discussion_r3913884950
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -1,122 +1,127 @@
> [...]
>      requests
>      requests-ntlm
> -    setuptools
> -    urllib3
> -  ];
> +    requests-toolbelt
> +  ]
> +  ++ lib.optional includeRustBackend finalAttrs.passthru.dirsearch-native

Ok i don't really get what optional-dependencies does
how do i acquire a package with those added?
Do i have to do a python3.withPackages for that?
