From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu24: 24.0.1 -> 24.0.2
Date: Tue, 12 Aug 2025 20:59:13 +0000
Message-ID: <425621.rc2271219054@nixpkgs.nixlore.dev>
In-Reply-To: <425621.patch.78c5476c267d@nixpkgs.nixlore.dev>
References: <425621@nixpkgs.nixlore.dev> <425621.patch.78c5476c267d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425621#discussion_r2271219054
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/24.nix b/pkgs/development/compilers/zulu/24.nix
> @@ -5,52 +5,49 @@
>  }@args:
>  
>  let
> -  # For 24 JDK FX is newer than regular JDK
> -  zuluVersion = if enableJavaFX then "24.30.13" else "24.30.11";
> +  # For 24 JDK FX can be different version than regular JDK
> +  zuluVersion = if enableJavaFX then "24.32.13" else "24.32.13";

Should these be the same?
