From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.extunix: init at 0.4.4
Date: Tue, 09 Dec 2025 16:18:57 +0000
Message-ID: <467932.rc2603374618@nixpkgs.nixlore.dev>
In-Reply-To: <467932.patch.a2fa3506ab17@nixpkgs.nixlore.dev>
References: <467932@nixpkgs.nixlore.dev> <467932.patch.a2fa3506ab17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467932#discussion_r2603374618
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/extunix/default.nix b/pkgs/development/ocaml-modules/extunix/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    dune-configurator
> +    ppxlib
> +  ];
> +
> +  propagatedBuildInputs = [
> +    dune-configurator

```suggestion
```
