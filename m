From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: set meta.{description,maintainers,license}
Date: Sat, 16 May 2026 19:24:52 +0000
Message-ID: <520679.rc3253342184@nixpkgs.nixlore.dev>
In-Reply-To: <520679.rc3251992500@nixpkgs.nixlore.dev>
References: <520679@nixpkgs.nixlore.dev> <520679.rc3251992500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520679#discussion_r3253342184
X-GitHub-Login: Sigmanificient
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

added you
