From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pirate-radio-launcher: init at 0.14.0
Date: Tue, 08 Dec 2026 16:39:31 +0000
Message-ID: <598414.rc4844184626@nixpkgs.nixlore.dev>
In-Reply-To: <598414.patch.4d53bc0a2fe5@nixpkgs.nixlore.dev>
References: <598414@nixpkgs.nixlore.dev> <598414.patch.4d53bc0a2fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598414#discussion_r4844184626
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pirate-radio-launcher/package.nix b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  meta = {
> +    description = "Unofficial launcher for the game Knockout City";
> +    homepage = "https://kocity.cc/launcher";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = [ lib.maintainers.liamthexpl0rer ];
> +    mainProgram = "launcher";

The generic `launcher` binary can be a problem and easily collide, why not rename to `pirate-radio-launcher`?
