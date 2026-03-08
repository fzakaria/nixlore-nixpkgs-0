From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{gotrue,supafunc}: drop
Date: Sun, 08 Mar 2026 15:51:03 +0000
Message-ID: <497938.rc2902016376@nixpkgs.nixlore.dev>
In-Reply-To: <497938.patch.d8ca29fbe560@nixpkgs.nixlore.dev>
References: <497938@nixpkgs.nixlore.dev> <497938.patch.d8ca29fbe560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497938#discussion_r2902016376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -528,6 +529,7 @@ mapAliases {
>    sqlalchemy-views = throw "'sqlalchemy-views' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-09
>    sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
>    subunit2sql = throw "subunit2sql has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
> +  supafunc = throw "'supafunc' has been renamed to/replaced by 'supabase-functions'"; # Added 2026-03-08

```suggestion
  supafunc = throw "'supafunc' has been replaced by 'supabase-functions'"; # Added 2026-03-08
```
