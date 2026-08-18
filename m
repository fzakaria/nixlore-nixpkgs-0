From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 18:18:42 +0000
Message-ID: <553241.rc3806757127@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.b4d58d866e52@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.b4d58d866e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3806757127
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/drom/default.nix b/pkgs/development/ocaml-modules/drom/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "drom_lib"
> +    "drom_toml"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "drom is a wrapper over opam/dune in an attempt to provide a cargo-like user experience.";

```suggestion
    description = "Drom is a wrapper over opam/dune in an attempt to provide a cargo-like user experience";
```
