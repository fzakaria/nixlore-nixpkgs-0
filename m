From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: set meta.{description,maintainers,license}
Date: Sat, 16 May 2026 04:03:29 +0000
Message-ID: <520679.rc3251992500@nixpkgs.nixlore.dev>
In-Reply-To: <520679.patch.25295464d693@nixpkgs.nixlore.dev>
References: <520679@nixpkgs.nixlore.dev> <520679.patch.25295464d693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520679#discussion_r3251992500
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -750,6 +750,14 @@ with pkgs;
> [...]
>    installFonts = makeSetupHook {
>      name = "install-fonts-hook";
> +    meta = {
> +      description = "Copies standard font extension into their respective installation path";
> +      maintainers = with lib.maintainers; [
> +        pancaek
> +        sigmanificient
> +      ];

Feel free to also add me to the list here
