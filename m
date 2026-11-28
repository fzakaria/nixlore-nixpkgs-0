From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet-{orbit,desktop}: 1.55.0 -> 1.63.0
Date: Sat, 28 Nov 2026 13:49:12 +0000
Message-ID: <556865.rc4727259431@nixpkgs.nixlore.dev>
In-Reply-To: <556865.patch.3083fd136ac5@nixpkgs.nixlore.dev>
References: <556865@nixpkgs.nixlore.dev> <556865.patch.3083fd136ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556865#discussion_r4727259431
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet-desktop/package.nix b/pkgs/by-name/fl/fleet-desktop/package.nix
> @@ -9,13 +9,11 @@
>    versionCheckHook,
>  }:
>  
> -buildGoModule {
> +buildGo127Module {
>    pname = "fleet-desktop";

we can revert this to use `buildGoModule`.
