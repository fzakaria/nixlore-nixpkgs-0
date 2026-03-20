From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: 1.9.1 -> 1.10.1
Date: Fri, 20 Mar 2026 15:31:19 +0000
Message-ID: <501657.rc2966451550@nixpkgs.nixlore.dev>
In-Reply-To: <501657.patch.08942d35f10f@nixpkgs.nixlore.dev>
References: <501657@nixpkgs.nixlore.dev> <501657.patch.08942d35f10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501657#discussion_r2966451550
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
> @@ -8,24 +8,18 @@
> [...]
>      pname = "blink-fuzzy-lib";
>  
> -    cargoHash = "sha256-Qdt8O7IGj2HySb1jxsv3m33ZxJg96Ckw26oTEEyQjfs=";
> -
> -    # NOTE: The only change in frizbee 0.7.0 was nixpkgs incompatible rust semantic changes
> -    # Patch just reverts https://github.com/saghen/blink.cmp/commit/cc824ec85b789a54d05241389993c6ab8c040810
> -    cargoPatches = [
> -      ./0001-pin-frizbee-0.6.0.patch

The file is still there - could you drop it too?
