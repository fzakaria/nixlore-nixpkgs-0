From: "Sulfiore" <Sulfiore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-desktop: init at 7.0.120
Date: Tue, 29 Jul 2025 18:05:21 +0000
Message-ID: <429417.rc2240587464@nixpkgs.nixlore.dev>
In-Reply-To: <429417.rc2240575561@nixpkgs.nixlore.dev>
References: <429417@nixpkgs.nixlore.dev> <429417.rc2240575561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429417#discussion_r2240587464
X-GitHub-Login: Sulfiore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-desktop/package.nix b/pkgs/by-name/de/deezer-desktop/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      substituteInPlace $out/share/applications/deezer-desktop.desktop \
> +        --replace "Exec=AppRun" "Exec=${pname}"
> +
> +      cp -r ${contents}/usr/share/* $out/share
> +    '';
> +
> +  meta = with lib; {
> +    description = "Next generation notepad-based calculator, built with extendibility and privacy in mind";

I need to read more carefully what I copy from the templates \o/
