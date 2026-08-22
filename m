From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frogatto: fix invalid unstable version scheme
Date: Sat, 22 Aug 2026 14:57:34 +0000
Message-ID: <555346.rc3836300213@nixpkgs.nixlore.dev>
In-Reply-To: <555346.patch.3bfcc7e5043b@nixpkgs.nixlore.dev>
References: <555346@nixpkgs.nixlore.dev> <555346.patch.3bfcc7e5043b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555346#discussion_r3836300213
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frogatto/data.nix b/pkgs/by-name/fr/frogatto/data.nix
> @@ -6,7 +6,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "frogatto-data";
> -  version = "unstable-2023-02-27";
> +  version = "0-unstable-2023-02-27";

```suggestion
  version = "1.3.1-unstable-2023-02-27";
```
