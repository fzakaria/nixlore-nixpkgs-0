From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 08 Dec 2025 11:07:35 +0000
Message-ID: <452275.rc2598184924@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2598073305@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2598073305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2598184924
X-GitHub-Login: aciceri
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

I've already added a comment at the beginning of the file. Do you want me to move it here?
`.so` is referred also in `package.nix`, do you want me to add a comment there too?
