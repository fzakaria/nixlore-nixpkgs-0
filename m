From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 18:19:09 +0000
Message-ID: <553241.rc3806760543@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.b21e07a39601@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.b21e07a39601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3806760543
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ez_api/default.nix b/pkgs/development/ocaml-modules/ez_api/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    ezjsonm
> +    uuidm
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Easily build clients and servers on top of a common REST API, automatically derived from OCaml types.";

```suggestion
    description = "Easily build clients and servers on top of a common REST API, automatically derived from OCaml types";
```
