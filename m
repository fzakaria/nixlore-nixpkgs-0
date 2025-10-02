From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.phart: init at 1.1.4
Date: Thu, 02 Oct 2025 20:52:42 +0000
Message-ID: <446370.rc2400037916@nixpkgs.nixlore.dev>
In-Reply-To: <446370.patch.873d2209f99a@nixpkgs.nixlore.dev>
References: <446370@nixpkgs.nixlore.dev> <446370.patch.873d2209f99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446370#discussion_r2400037916
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Python Hierarchical ASCII Representation Tool";
> +    homepage = "https://github.com/scottvr/phart";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ b-rodrigues ];
> +    mainProgram = "phart";

Since it seems to be usable both as library and application, you may also add `toPythonApplication`:
https://github.com/NixOS/nixpkgs/blob/da141c5ae1b93940334204fa80addfeb63e3005d/doc/languages-frameworks/python.section.md?plain=1#L334
