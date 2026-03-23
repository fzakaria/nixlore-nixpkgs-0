From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruffus: drop
Date: Mon, 23 Mar 2026 19:58:38 +0000
Message-ID: <501909.rc2977271555@nixpkgs.nixlore.dev>
In-Reply-To: <501909.patch.a9ba7631b7a2@nixpkgs.nixlore.dev>
References: <501909@nixpkgs.nixlore.dev> <501909.patch.a9ba7631b7a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501909#discussion_r2977271555
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -497,6 +497,7 @@ mapAliases {
>    ruamel_base = throw "'ruamel_base' has been renamed to/replaced by 'ruamel-base'"; # Converted to throw 2025-10-29
>    ruamel_yaml = throw "'ruamel_yaml' has been renamed to/replaced by 'ruamel-yaml'"; # Converted to throw 2025-10-29
>    ruamel_yaml_clib = throw "'ruamel_yaml_clib' has been renamed to/replaced by 'ruamel-yaml-clib'"; # Converted to throw 2025-10-29
> +  ruffus = throw "ruffus has been removed as it was unmaintained and abandoned upstream"; # Added 2026-03-21

```suggestion
  ruffus = throw "'ruffus' has been removed as it was unmaintained and abandoned upstream"; # Added 2026-03-21
```

Missing the quote.
