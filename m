From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 07:00:47 +0000
Message-ID: <573917.rc4267719217@nixpkgs.nixlore.dev>
In-Reply-To: <573917.patch.efbb5cc99ed0@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.patch.efbb5cc99ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4267719217
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
> @@ -0,0 +1,15 @@
> [...]
> +makeSetupHook {
> +  name = "pkg-config-check-hook";
> +
> +  propagatedNativeBuildInputs = [ pkg-config ];
> +
> +  substitutions = {
> +    pkgconfig = lib.getExe pkg-config;
> +  };

TODO: add tests like https://github.com/NixOS/nixpkgs/pull/558216
