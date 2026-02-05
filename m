From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfr: remove (`gcc-15` build failure)
Date: Thu, 05 Feb 2026 08:58:46 +0000
Message-ID: <484866.rc2767829270@nixpkgs.nixlore.dev>
In-Reply-To: <484866.patch.39cbb81b04e3@nixpkgs.nixlore.dev>
References: <484866@nixpkgs.nixlore.dev> <484866.patch.39cbb81b04e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484866#discussion_r2767829270
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -361,6 +361,7 @@ mapAliases {
>    belle-sip = throw "'belle-sip' has been moved to 'linphonePackages.belle-sip'"; # Added 2025-09-20
>    belr = throw "'belr' has been moved to 'linphonePackages.belr'"; # Added 2025-09-20
>    bfc = throw "bfc has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
> +  bfr = throw "bfc has been removed, did not update since 2004, fails to build on gcc-15, no homepage"; # Added 2026-01-28

```suggestion
  bfr = throw "bfr has been removed, did not update since 2004, fails to build on gcc-15, no homepage"; # Added 2026-01-28
```
