From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 12:37:33 +0000
Message-ID: <511524.rc3137716550@nixpkgs.nixlore.dev>
In-Reply-To: <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3137716550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/Qq/default.nix b/pkgs/development/lean-modules/Qq/default.nix
> @@ -6,12 +7,12 @@
>  
>  buildLakePackage {
>    pname = "lean4-Qq";
> -  version = "4.29.0";
> +  version = "0-unstable-2026-03-28";

```suggestion
  version = "4.29.0-unstable-2026-03-28";
```
we want to use the latest stable version number if there is one instead of 0
