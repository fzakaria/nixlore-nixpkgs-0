From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kanshi: 1.8.0 -> 1.9.0, nixos/kanshi: init module
Date: Sun, 15 Mar 2026 20:36:34 +0000
Message-ID: <497540.rc2937317084@nixpkgs.nixlore.dev>
In-Reply-To: <497540.patch.a6ab8ff8e430@nixpkgs.nixlore.dev>
References: <497540@nixpkgs.nixlore.dev> <497540.patch.a6ab8ff8e430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497540#discussion_r2937317084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vali/package.nix b/pkgs/by-name/va/vali/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    json_c
> +    aml
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "A C library and code generator for Varlink";

```suggestion
    description = "C library and code generator for Varlink";
```
