From: "zabenn" <zabenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Tue, 23 Jun 2026 17:03:44 +0000
Message-ID: <533148.rc3461527179@nixpkgs.nixlore.dev>
In-Reply-To: <533148.rc3461504380@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev> <533148.rc3461504380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#discussion_r3461527179
X-GitHub-Login: zabenn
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

Yeah I noticed you did that for 4.6 so I copied that, but I appreciate you breaking down the explanation for me
