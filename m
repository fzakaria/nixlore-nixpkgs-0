From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Thu, 10 Dec 2026 07:01:02 +0000
Message-ID: <599253.rc4868665731@nixpkgs.nixlore.dev>
In-Reply-To: <599253.rc4859403564@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.rc4859403564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4868665731
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keeper-commander/package.nix b/pkgs/by-name/ke/keeper-commander/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  pythonRelaxDeps = [ "protobuf" ];

`protobuf<7,>=6.33.5 not satisfied by version 7.36.2`
