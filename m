From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoctor-with-extensions: add 'prawn-gmagick' gem for WebP support
Date: Thu, 21 May 2026 00:09:04 +0000
Message-ID: <522397.rc3277869376@nixpkgs.nixlore.dev>
In-Reply-To: <522397.patch.91745d869ef4@nixpkgs.nixlore.dev>
References: <522397@nixpkgs.nixlore.dev> <522397.patch.91745d869ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522397#discussion_r3277869376
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -892,6 +892,11 @@ in
>      buildFlags = [ "--without-imlib2-config" ];
>    };
>  
> +  prawn-gmagick = attrs: {
> +    buildInputs = [ graphicsmagick ];
> +    nativeBuildInputs = [ pkg-config ];
> +  };
> +

Are you sure this is needed? If it is, then it is a bit weird how you committed this before the 2nd `asciidoctor-with-extensions` PR.
