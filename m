From: "JasperSurmont" <JasperSurmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: 0.20.0 -> 0.20.6
Date: Sun, 04 Jan 2026 15:59:22 +0000
Message-ID: <466944.rc2659760308@nixpkgs.nixlore.dev>
In-Reply-To: <466944.rc2649375731@nixpkgs.nixlore.dev>
References: <466944@nixpkgs.nixlore.dev> <466944.rc2649375731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466944#discussion_r2659760308
X-GitHub-Login: JasperSurmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -23,34 +23,38 @@
> [...]
>  }:
>  let
> -  cef = cef-binary.override {
> -    version = "126.2.18";
> -    gitRevision = "3647d39";
> -    chromiumVersion = "126.0.6478.183";
> +  cef = cef-binary.overrideAttrs (oldAttrs: {
> +    version = "141.0.7";

Hey, thanks for the review. I have no clue what happened, apparently I pushed an old version (as you can also see on the 0.20.0). I'll make an update later where we also pull from codeberg
