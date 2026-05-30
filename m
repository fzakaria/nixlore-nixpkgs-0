From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Sat, 30 May 2026 18:08:20 +0000
Message-ID: <525997.rc3329110195@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3329088309@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3329088309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3329110195
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protoscan/default.nix b/pkgs/development/python-modules/protoscan/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    click
> +    protobuf
> +    fdp-scan
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = false;

Oh it currently doesn't have tests? I didn't check this, just noticed a test folder so I was wondering if they might not be working.
