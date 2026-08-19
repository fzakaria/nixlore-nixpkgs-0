From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Wed, 19 Aug 2026 13:00:03 +0000
Message-ID: <553241.rc3813159477@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3806072093@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3806072093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3813159477
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix b/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +  doCheck = false;
> +  checkInputs = [
> +    ansiterminal
> +    alcotest
> +    autofonce
> +  ];
> +
> +  passthru.gnucobol = gnucobol';

I moved it to an input, so it can be overridden with `superbol-studio-oss.override { gnucobol' = <...>; }`
