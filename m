From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base24-schemes: init at 0-unstable-2025-11-08
Date: Mon, 01 Jun 2026 11:56:48 +0000
Message-ID: <525983.rc3333909377@nixpkgs.nixlore.dev>
In-Reply-To: <525983.rc3330300270@nixpkgs.nixlore.dev>
References: <525983@nixpkgs.nixlore.dev> <525983.rc3330300270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525983#discussion_r3333909377
X-GitHub-Login: nyxar77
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

yeah my bad gang, busy with school and stuff :pray: 
i believe i got it right this time
