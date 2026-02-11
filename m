From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Wed, 11 Feb 2026 13:38:23 +0000
Message-ID: <488386.rc2793346436@nixpkgs.nixlore.dev>
In-Reply-To: <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2793346436
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pymcuprog/package.nix b/pkgs/by-name/py/pymcuprog/package.nix
> @@ -0,0 +1,5 @@
> +{
> +  python3Packages,
> +}:
> +
> +python3Packages.toPythonApplication python3Packages.pymcuprog

```suggestion
{ python3Packages }: with python3Packages; toPythonApplication pymcuprog
```
Just use `with` and don't forget to use `nixfmt` to format your changes.
