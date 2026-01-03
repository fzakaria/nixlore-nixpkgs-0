From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoswap: init at 1.2.2
Date: Sat, 03 Jan 2026 19:25:16 +0000
Message-ID: <476674.rc2659100141@nixpkgs.nixlore.dev>
In-Reply-To: <476674.patch.d2e0c572bed9@nixpkgs.nixlore.dev>
References: <476674@nixpkgs.nixlore.dev> <476674.patch.d2e0c572bed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476674#discussion_r2659100141
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retoswap/package.nix b/pkgs/by-name/re/retoswap/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pname = "haveno-reto";
> +    inherit version src;
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/applications
> +      mkdir -p $out/share/icons/hicolor/256x256/apps
> +
> +      cp ${icon} $out/share/icons/hicolor/256x256/apps/haveno-reto.png

`icon` does not seems defined here?
