From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pirate-radio-launcher: init at 0.14.0
Date: Mon, 07 Dec 2026 01:44:01 +0000
Message-ID: <598414.rc4820034564@nixpkgs.nixlore.dev>
In-Reply-To: <598414.r6214600453@nixpkgs.nixlore.dev>
References: <598414@nixpkgs.nixlore.dev> <598414.r6214600453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598414#discussion_r4820034564
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pirateradiolauncher/package.nix b/pkgs/by-name/pi/pirateradiolauncher/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    mkdir $out
> +    mv usr/* $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "An unofficial launcher for the game Knockout City";

```suggestion
    description = "Unofficial launcher for the game Knockout City";
```
