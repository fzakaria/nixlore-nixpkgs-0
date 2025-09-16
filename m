From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 4.4.1-stable -> 4.5-stable
Date: Tue, 16 Sep 2025 18:50:25 +0000
Message-ID: <443435.rc2353365072@nixpkgs.nixlore.dev>
In-Reply-To: <443435.patch.fd5fbeb2cb46@nixpkgs.nixlore.dev>
References: <443435@nixpkgs.nixlore.dev> <443435.patch.fd5fbeb2cb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443435#discussion_r2353365072
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -59,7 +59,8 @@ rec {
>  
>    godotPackages_4_3 = mkGodotPackages "4.3";
>    godotPackages_4_4 = mkGodotPackages "4.4";
> -  godotPackages_4 = godotPackages_4_4;
> +  godotPackages_4_5 = mkGodotPackages "4.5";
> +  godotPackages_4 = godotPackages_4_5;

If we decide to backport this, we'd probably want to keep _4 pointing to _4_4.  Perhaps it's worth making this a separate commit, so the breaking and non-breaking changes are separate?
