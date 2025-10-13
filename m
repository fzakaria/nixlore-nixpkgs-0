From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rode-central: init at 2.0.101-212
Date: Mon, 13 Oct 2025 18:42:02 +0000
Message-ID: <451229.rc2427064605@nixpkgs.nixlore.dev>
In-Reply-To: <451229.rc2426294305@nixpkgs.nixlore.dev>
References: <451229@nixpkgs.nixlore.dev> <451229.rc2426294305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451229#discussion_r2427064605
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rode-central/package.nix b/pkgs/by-name/ro/rode-central/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    mkdir -p $out/Applications
> +    mv Applications/RODE\ Central.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

AFAIK we do, and if not, we should. There's no sources, it's a DMG that gets unpacked, sometimes a PKG inside that also gets unpacked.
