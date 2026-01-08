From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hammerspoon: init at 1.1.0
Date: Thu, 08 Jan 2026 04:44:55 +0000
Message-ID: <477520.rc2670836925@nixpkgs.nixlore.dev>
In-Reply-To: <477520.patch.e793a8ea69d5@nixpkgs.nixlore.dev>
References: <477520@nixpkgs.nixlore.dev> <477520.patch.e793a8ea69d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477520#discussion_r2670836925
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hammerspoon/package.nix b/pkgs/by-name/ha/hammerspoon/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "hammerspoon";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Hammerspoon/hammerspoon/releases/download/${finalAttrs.version}/Hammerspoon-${finalAttrs.version}.zip";
> +    hash = "sha256-Oe+Qe3mE9s04d41b7jdyq6yL5rSKpGof9detzNQec7U=";
> +  };

Please look into building for source.
