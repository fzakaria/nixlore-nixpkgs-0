From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Mon, 09 Feb 2026 14:24:58 +0000
Message-ID: <488386.rc2782936051@nixpkgs.nixlore.dev>
In-Reply-To: <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2782936051
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13422,6 +13422,8 @@ self: super: with self; {
>  
>    pyecowitt = callPackage ../development/python-modules/pyecowitt { };
>  
> +  pyedbglib = callPackage ../development/python-modules/pyedbglib { };

```suggestion
  pyedbglib = callPackage ../development/python-modules/pyedbglib { };
  pymcuprog = callPackage ../development/python-modules/pymcuprog { };
```
You should also put `pymcuprog` in `python-packages.nix`. Put it alphabetically.
