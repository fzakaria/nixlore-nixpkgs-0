From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{calysto-scheme,yasi}: drop
Date: Sat, 31 Jan 2026 20:34:44 +0000
Message-ID: <483801.rc2749985345@nixpkgs.nixlore.dev>
In-Reply-To: <483801.patch.07ded7effe0f@nixpkgs.nixlore.dev>
References: <483801@nixpkgs.nixlore.dev> <483801.patch.07ded7effe0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483801#discussion_r2749985345
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -539,13 +540,13 @@ mapAliases {
>    xbox-webapi = throw "xbox-webapi was removed because Home Assistant switched to python-xbox"; # added 2025-12-03
>    XlsxWriter = throw "'XlsxWriter' has been renamed to/replaced by 'xlsxwriter'"; # Converted to throw 2025-10-29
>    y-py = throw "'y-py' has been removed as it was archived upstream; consider using 'pycrdt' instead"; # Added 2026-01-21
> -  Yapsy = throw "'Yapsy' has been renamed to/replaced by 'yapsy'"; # Converted to throw 2025-10-29
> +  Yapsy = throw ";'Yapsy' has been renamed to/replaced by 'yapsy'"; # Converted to throw 2025-10-29

```suggestion
  Yapsy = throw "'Yapsy' has been renamed to/replaced by 'yapsy'"; # Converted to throw 2025-10-29
```

I think you accidentally edited this throw.

LGTM otherwise.
