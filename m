From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Wed, 17 Dec 2025 15:19:15 +0000
Message-ID: <468537.rc2627484548@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2617043939@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2617043939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2627484548
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  # Contains a fopen() wrapper
> +  wrapperLibName = "libsane-smfp-wrapper.so";
> +  wrapperLib = stdenv.mkDerivation (finalAttrs: {
> +    pname = "libsane-smfp-wrapper-lib";
> +    inherit version;
> +
> +    nativeBuildInputs = [ breakpointHook ];

Ooops, not needed, of course, removed, thanks!
