From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python3Packages.,lib}dynd: drop
Date: Tue, 24 Mar 2026 00:44:32 +0000
Message-ID: <502867.rc2978391945@nixpkgs.nixlore.dev>
In-Reply-To: <502867.patch.5e877cb93d35@nixpkgs.nixlore.dev>
References: <502867@nixpkgs.nixlore.dev> <502867.patch.5e877cb93d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502867#discussion_r2978391945
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1035,6 +1035,7 @@ mapAliases {
>    libdevil = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
>    libdevil-nox = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
>    libdwarf-lite = throw "`libdwarf-lite` has been replaced by `libdwarf` as it's mostly a mirror"; # Added 2025-06-16
> +  libdynd = throw "'libdynd' has been removed due to lack of maintenace"; # Added 2026-03-24

```suggestion
  libdynd = throw "'libdynd' has been removed due to lack of maintenance"; # Added 2026-03-24
```
