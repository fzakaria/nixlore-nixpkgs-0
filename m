From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ete: init at 0-unstable-2025-08-17
Date: Fri, 07 Nov 2025 18:23:02 +0000
Message-ID: <448949.rc2504908075@nixpkgs.nixlore.dev>
In-Reply-To: <448949.patch.d19f33e39448@nixpkgs.nixlore.dev>
References: <448949@nixpkgs.nixlore.dev> <448949.patch.d19f33e39448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448949#discussion_r2504908075
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ete/package.nix b/pkgs/by-name/et/ete/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      cc-by-nc-sa-30
> +    ];
> +    mainProgram = "ete." + (if stdenv.hostPlatform.isi686 then "x86" else "x86_64");
> +    maintainers = with lib.maintainers; [
> +      ashleyghooper
> +      drupol
> +    ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = [ "i686-linux" "x86_64-linux" ];
