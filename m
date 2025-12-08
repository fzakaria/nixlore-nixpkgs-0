From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 08 Dec 2025 10:46:27 +0000
Message-ID: <452275.rc2598073305@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2598073305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/grammars.nix b/pkgs/by-name/he/helix/grammars.nix
> @@ -0,0 +1,75 @@
> [...]
> +        runHook postBuild
> +      '';
> +
> +      installPhase = ''
> +        runHook preInstall
> +
> +        mkdir $out
> +        mv $NAME.so $out/

Fine for me then keeping the .so then but a short comment would be nice as that is kinda unexpected.
