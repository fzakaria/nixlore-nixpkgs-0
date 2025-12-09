From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{promtheus,-app}: 1.2 -> 1.3
Date: Tue, 09 Dec 2025 04:47:01 +0000
Message-ID: <469177.rc2601079391@nixpkgs.nixlore.dev>
In-Reply-To: <469177.patch.8ca02f1a5be8@nixpkgs.nixlore.dev>
References: <469177@nixpkgs.nixlore.dev> <469177.patch.8ca02f1a5be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469177#discussion_r2601079391
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/prometheus/app.nix b/pkgs/development/ocaml-modules/prometheus/app.nix
> @@ -0,0 +1,57 @@
> [...]
> +    version
> +    src
> +    ;
> +
> +  minimalOCamlVersion = "4.08";
> +
> +  duneVersion = "3";
> +

```suggestion
```

These redundant lines can be removed.
