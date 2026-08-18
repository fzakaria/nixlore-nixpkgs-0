From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 18:23:24 +0000
Message-ID: <553241.rc3806790122@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.1c4e6851bfe8@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.1c4e6851bfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3806790122
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/autofonce/default.nix b/pkgs/development/ocaml-modules/autofonce/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "ez_win32"
> +    "ez_call"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "A modern runner for GNU Autoconf testsuites in m4";

```suggestion
    description = "Modern runner for GNU Autoconf testsuites in m4";
```
