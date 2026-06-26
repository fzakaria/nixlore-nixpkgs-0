From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ansi: init at 0.7.0
Date: Fri, 26 Jun 2026 10:41:51 +0000
Message-ID: <535547.rc3480815807@nixpkgs.nixlore.dev>
In-Reply-To: <535547.patch.a625efad9c10@nixpkgs.nixlore.dev>
References: <535547@nixpkgs.nixlore.dev> <535547.patch.a625efad9c10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535547#discussion_r3480815807
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ansi/default.nix b/pkgs/development/ocaml-modules/ansi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    tyxml
> +  ];
> +
> +  checkInputs = [
> +    alcotest
> +  ];
> +
> +  doCheck = true;

I think it's the default and can be removed.
