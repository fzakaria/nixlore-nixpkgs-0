From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrador: init at 0-unstable-2026-01-05
Date: Fri, 20 Feb 2026 00:38:33 +0000
Message-ID: <477199.rc2830816768@nixpkgs.nixlore.dev>
In-Reply-To: <477199.rc2664951158@nixpkgs.nixlore.dev>
References: <477199@nixpkgs.nixlore.dev> <477199.rc2664951158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477199#discussion_r2830816768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrador/package.nix b/pkgs/by-name/la/labrador/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +      The EspoTek Labrador is an open-source board that turns your PC into a
> +      full-featured electronics lab bench, complete with oscilloscope, signal
> +      generator, logic analyzer, and more. This package provides the Qt5
> +      desktop application for interfacing with the Labrador hardware.
> +    '';
> +    homepage = "https://github.com/espotek-org/Labrador";
> +    license = lib.licenses.gpl3Only;
> +    # maintainers = with lib.maintainers; [ randomizedcoder ];

Just add yourself to that list. I don't think there are currently plans to split that file.
