From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base24-schemes: init at 0-unstable-2025-11-08
Date: Sun, 31 May 2026 13:44:28 +0000
Message-ID: <525983.rc3330300270@nixpkgs.nixlore.dev>
In-Reply-To: <525983.patch.f996090d1c65@nixpkgs.nixlore.dev>
References: <525983@nixpkgs.nixlore.dev> <525983.patch.f996090d1c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525983#discussion_r3330300270
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base24-schemes/package.nix b/pkgs/by-name/ba/base24-schemes/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    install base24/*.yaml $out/share/themes/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = base16-schemes.meta // {
> +    description = "Base24 color schemes from Tinted Theming";
> +    maintainers = [ ];

consider maintaining this package, otherwise it might get dropped at some point, because nobody cares about it
