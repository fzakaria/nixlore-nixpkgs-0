From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-browser: init at 1.4.0
Date: Wed, 01 Oct 2025 21:49:17 +0000
Message-ID: <447741.rc2395990506@nixpkgs.nixlore.dev>
In-Reply-To: <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
References: <447741@nixpkgs.nixlore.dev> <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447741#discussion_r2395990506
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocp-browser/default.nix b/pkgs/development/tools/ocaml/ocp-browser/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    zed
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/OCamlPro/ocp-index";
> +    description = "Console browser for the documentation of installed OCaml libraries";
> +    changelog = "https://github.com/OCamlPro/ocp-index/raw/${version}/CHANGES.md";
> +    license = lib.licenses.lgpl3;

```suggestion
    license = lib.licenses.lgpl3Only;
```
