From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-browser: init at 1.4.0
Date: Wed, 01 Oct 2025 21:49:35 +0000
Message-ID: <447741.rc2395991055@nixpkgs.nixlore.dev>
In-Reply-To: <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
References: <447741@nixpkgs.nixlore.dev> <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447741#discussion_r2395991055
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocp-browser/default.nix b/pkgs/development/tools/ocaml/ocp-browser/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "1.4.0";
> +
> +  minimalOCamlVersion = "4.08";
> +
> +  src = fetchFromGitHub {
> +    owner = "OCamlPro";
> +    repo = "ocp-index";
> +    rev = version;

```suggestion
    tag = version;
```
