From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] folo: 0.6.3 -> 1.10.0; add nix-update-script
Date: Mon, 29 Jun 2026 20:23:13 +0000
Message-ID: <442838.rc3494494522@nixpkgs.nixlore.dev>
In-Reply-To: <442838.rc3488425005@nixpkgs.nixlore.dev>
References: <442838@nixpkgs.nixlore.dev> <442838.rc3488425005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442838#discussion_r3494494522
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
> @@ -109,24 +115,34 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^desktop/v([0-9]+\\.[0-9]+\\.[0-9]+)$"
> +    ];
> +  };

It works for me too now :)
