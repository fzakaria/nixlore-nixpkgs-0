From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ubase: Init at 0.20
Date: Tue, 14 Oct 2025 13:37:54 +0000
Message-ID: <451932.rc2429232504@nixpkgs.nixlore.dev>
In-Reply-To: <451932.patch.c22b76d76024@nixpkgs.nixlore.dev>
References: <451932@nixpkgs.nixlore.dev> <451932.patch.c22b76d76024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451932#discussion_r2429232504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ubase/default.nix b/pkgs/development/ocaml-modules/ubase/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.20";
> +
> +  minimalOCamlVersion = "4.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sanette";
> +    repo = "ubase";
> +    rev = "${version}";

```suggestion
    tag = version;
```
