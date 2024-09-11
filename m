From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Wed, 11 Sep 2024 18:29:30 +0000
Message-ID: <341215.rc1755298979@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1755187425@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1755187425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1755298979
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qubes-core-qrexec/default.nix b/pkgs/development/python-modules/qubes-core-qrexec/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +      util-agent-bootstrap
> +    ];
> +
> +    postInstall = ''
> +      mv $out/usr/* $out/
> +      rm -rf $out/usr
> +      # Scripts: qubes-rpc-multiplexer
> +      cp ../lib/* $out/bin/

It is installed to bin, it is just located in lib in source code.
I want however to split some of sbin binaries to libexec
