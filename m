From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: init at v26.9.6
Date: Sat, 05 Sep 2026 14:31:26 +0000
Message-ID: <558841.rc3940922895@nixpkgs.nixlore.dev>
In-Reply-To: <558841.patch.de63d782a5b7@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev> <558841.patch.de63d782a5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841#discussion_r3940922895
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +}:
> +
> +let
> +  version = "26.9.2";
> +  src = fetchFromCodeberg {
> +    owner = "InkyCap";
> +    repo = "app";
> +    rev = "v${version}";

Can you try using tag in place of rev ?
