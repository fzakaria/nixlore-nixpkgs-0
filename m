From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bindle: drop
Date: Fri, 24 Oct 2025 21:15:22 +0000
Message-ID: <455361.rc2461997331@nixpkgs.nixlore.dev>
In-Reply-To: <455361.patch.1a70c49e9ba4@nixpkgs.nixlore.dev>
References: <455361@nixpkgs.nixlore.dev> <455361.patch.1a70c49e9ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455361#discussion_r2461997331
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -538,6 +538,7 @@ mapAliases {
>    betterbird-unwrapped = throw "betterbird has been removed as there were insufficient maintainer resources to keep up with security updates"; # Added 2024-10-25
>    bfc = throw "bfc has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
>    bibata-extra-cursors = throw "bibata-cursors has been removed as it was broken"; # Added 2024-07-15
> +  bindle = throw "bindle has been removed since it is vulnerable to CVE-2025-62518 and upstream has been archived";

```suggestion
  bindle = throw "bindle has been removed since it is vulnerable to CVE-2025-62518 and upstream has been archived"; # Added 2025-10-24
```
