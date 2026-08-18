From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 18:22:42 +0000
Message-ID: <553241.rc3806785145@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.a1b255efb567@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.a1b255efb567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3806785145
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ez_opam_file/default.nix b/pkgs/development/ocaml-modules/ez_opam_file/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ppx_expect
> +    opam-file-format
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "a compatibility library for opam-file-format";

```suggestion
    description = "Compatibility library for opam-file-format";
```
