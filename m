From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gancio: fix build by pinning nodejs
Date: Tue, 13 Jan 2026 12:19:44 +0000
Message-ID: <479380.rc2686173919@nixpkgs.nixlore.dev>
In-Reply-To: <479380.patch.264741c191a6@nixpkgs.nixlore.dev>
References: <479380@nixpkgs.nixlore.dev> <479380.patch.264741c191a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479380#discussion_r2686173919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/plugins.nix b/pkgs/by-name/ga/gancio/plugins.nix
> @@ -1,4 +1,4 @@
> -{ callPackage, nodejs }:
> +{ callPackage, ... }:

```suggestion
{ callPackage }:
```
