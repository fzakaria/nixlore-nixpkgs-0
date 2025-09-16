From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.validsdp: init at 1.1.0
Date: Tue, 16 Sep 2025 13:43:41 +0000
Message-ID: <443419.rc2352568819@nixpkgs.nixlore.dev>
In-Reply-To: <443419.patch.3f0423535849@nixpkgs.nixlore.dev>
References: <443419@nixpkgs.nixlore.dev> <443419.patch.3f0423535849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443419#discussion_r2352568819
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/osdp/default.nix b/pkgs/development/ocaml-modules/osdp/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      csdp
> +    ];
> +    propagatedBuildInputs = [
> +      zarith
> +      ocplib-simplex
> +      csdp
> +    ];
> +    strictDeps = true;

```suggestion
```

Same here.
