From: "alexrosette" <alexrosette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arashi: init at unstable-2025-08-14
Date: Thu, 14 Aug 2025 20:23:23 +0000
Message-ID: <433675.rc2277649484@nixpkgs.nixlore.dev>
In-Reply-To: <433675.rc2277503178@nixpkgs.nixlore.dev>
References: <433675@nixpkgs.nixlore.dev> <433675.rc2277503178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433675#discussion_r2277649484
X-GitHub-Login: alexrosette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/arashi-icon-theme/default.nix b/pkgs/data/icons/arashi-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Arashi icon theme";
> +    homepage = "https://github.com/0hStormy/Arashi";
> +    license = licenses.gpl3;

To be honest, I didn't really understand what license the developer arashi uses, so I decided to install gpl. But now I've looked into it and understood everything!
