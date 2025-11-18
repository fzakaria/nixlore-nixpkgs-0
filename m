From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eb-garamond: disable ttfautohint's GUI
Date: Tue, 18 Nov 2025 22:53:20 +0000
Message-ID: <463023.rc2539871105@nixpkgs.nixlore.dev>
In-Reply-To: <463023.patch.8151f333a612@nixpkgs.nixlore.dev>
References: <463023@nixpkgs.nixlore.dev> <463023.patch.8151f333a612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463023#discussion_r2539871105
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
> @@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation rec {
>    nativeBuildInputs = [
>      python3
>      python3.pkgs.fontforge
> -    ttfautohint
> +    (ttfautohint.override { enableGUI = false; })

Or use the attr `ttfautohint-nox`?
