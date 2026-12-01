From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] galmuri: init at 2.40.4
Date: Tue, 01 Dec 2026 23:10:30 +0000
Message-ID: <583472.rc4762348354@nixpkgs.nixlore.dev>
In-Reply-To: <583472.patch.5aab875c5e2a@nixpkgs.nixlore.dev>
References: <583472@nixpkgs.nixlore.dev> <583472.patch.5aab875c5e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583472#discussion_r4762348354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galmuri/package.nix b/pkgs/by-name/ga/galmuri/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm444 *.ttf -t $out/share/fonts/truetype
> +    install -Dm444 *.bdf -t $out/share/fonts/misc
> +    install -Dm444 *.woff2 -t $out/share/fonts/woff2
> +    install -Dm444 LICENSE.txt -t $out/share/doc/galmuri

Can we use the installFonts hook here?
