From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 04:24:18 +0000
Message-ID: <479368.rc2688890655@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2687660325@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2687660325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2688890655
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +      [Desktop Entry]
> +      Name=Hytale Launcher
> +      Exec=hytale-launcher
> +      Type=Application
> +      Categories=Game;
> +      Terminal=false
> +      EOF
> +    '';

What's the `extraInstallCommands` for? `copyDesktopItems` would do the same thing, right?
