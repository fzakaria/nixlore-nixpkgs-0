From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Sat, 30 May 2026 21:50:28 +0000
Message-ID: <525997.rc3329369493@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3329088309@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3329088309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3329369493
X-GitHub-Login: douzebis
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

@felbinger , I plugged the tests back in.
