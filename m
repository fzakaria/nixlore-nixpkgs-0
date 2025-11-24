From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.{color,cpu,cpuid,dssi}: small cleaning
Date: Mon, 24 Nov 2025 09:43:23 +0000
Message-ID: <463101.rc2555461052@nixpkgs.nixlore.dev>
In-Reply-To: <463101.patch.c3d26471c470@nixpkgs.nixlore.dev>
References: <463101@nixpkgs.nixlore.dev> <463101.patch.c3d26471c470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463101#discussion_r2555461052
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cpu/default.nix b/pkgs/development/ocaml-modules/cpu/default.nix
> @@ -6,17 +6,15 @@
> [...]
> -
>    src = fetchFromGitHub {
>      owner = "UnixJunkie";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "1vir6gh1bhvxgj2fcn69c38yhw3jgk7dyikmw789m5ld2csnyjiv";
> +    repo = "cpu";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
