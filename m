From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 23:14:40 +0000
Message-ID: <438728.rc2312668149@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312668149
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,13 +1,18 @@
> [...]
> +  callPackage,
> +  installShellFiles,
>    nix-update-script,
> -  extraPackages ? [ ],
> -}:
> +  testers,
> +  ...
> +}@args:

```suggestion
  extraPackages ? null
}:
```
Keeping this strictly typed would be a bit neater
