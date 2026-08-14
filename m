From: "poach3r" <poach3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] es-de: init at 3.4.1
Date: Fri, 14 Aug 2026 22:53:34 +0000
Message-ID: <552778.rc3787646763@nixpkgs.nixlore.dev>
In-Reply-To: <552778.rc3787641990@nixpkgs.nixlore.dev>
References: <552778@nixpkgs.nixlore.dev> <552778.rc3787641990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552778#discussion_r3787646763
X-GitHub-Login: poach3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/es-de/package.nix b/pkgs/by-name/es/es-de/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  fetchurl,
> +}:
> +appimageTools.wrapType2 (finalAttrs: {
> +  pname = "es-de";
> +  version = "3.4.1";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.com/es-de/emulationstation-de/-/package_files/288156961/download";

`libfreeimage` is no longer in nixpkgs which es-de depends on so it can't be built from source.
