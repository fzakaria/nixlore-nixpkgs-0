From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutofilter: init at 0-unstable-2025-08-02
Date: Fri, 01 Aug 2025 15:18:22 +0000
Message-ID: <427946.rc2248242931@nixpkgs.nixlore.dev>
In-Reply-To: <427946.rc2246840144@nixpkgs.nixlore.dev>
References: <427946@nixpkgs.nixlore.dev> <427946.rc2246840144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427946#discussion_r2248242931
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutofilter/package.nix b/pkgs/by-name/pl/plutofilter/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    description = "single-header, zero-allocation image filter library";
> +    homepage = "https://github.com/sammycage/plutofilter";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    pkgConfigModules = [ "plutofilter" ];
> +    maintainers = with lib.maintainers; [
> +      RossSmyth
> +    ];

nixfmt doesn't complain, so no I will not.
