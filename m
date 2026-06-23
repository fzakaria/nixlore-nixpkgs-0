From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Tue, 23 Jun 2026 17:00:02 +0000
Message-ID: <533148.rc3461504380@nixpkgs.nixlore.dev>
In-Reply-To: <533148.patch.4d2c1e88b4ba@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev> <533148.patch.4d2c1e88b4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#discussion_r3461504380
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -61,6 +61,7 @@ rec {
>    godotPackages_4_4 = mkGodotPackages "4.4";
>    godotPackages_4_5 = mkGodotPackages "4.5";
>    godotPackages_4_6 = mkGodotPackages "4.6";
> +  godotPackages_4_7 = mkGodotPackages "4.7";
>    godotPackages_4 = godotPackages_4_6;

After this is merged, we should follow up with a _separate_ PR to move this to _4_7.  I've marked this PR to backport, so we don't want to do it here.

That way we get the new packages in 26.05, but the breaking changes (`godot_4`, `godot`) will stay in master.
