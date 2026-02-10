From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Tue, 10 Feb 2026 17:05:32 +0000
Message-ID: <488760.rc2789198740@nixpkgs.nixlore.dev>
In-Reply-To: <488760@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#discussion_r2789198740
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alt-ergo-free/default.nix b/pkgs/development/ocaml-modules/alt-ergo-free/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    seq
> +  ];
> +
> +  meta = {
> +    description = "High-performance theorem prover and SMT solver";
> +    homepage = "https://alt-ergo.ocamlpro.com/";
> +    license = lib.licenses.cecill-c;
> +    maintainers = with lib.maintainers; [ thoughtpolice ];

Do that person agree to be listed as maintainer here?
