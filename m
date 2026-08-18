From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 18:19:40 +0000
Message-ID: <553241.rc3806764673@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.f908985af668@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.f908985af668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3806764673
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ez_file/default.nix b/pkgs/development/ocaml-modules/ez_file/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    ocplib_stuff
> +    ppx_expect
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Library with helpers to manipulate files, read/write their content, search directories, etc.";

```suggestion
    description = "Library with helpers to manipulate files, read/write their content, search directories, etc";
```
