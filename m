From: "MaximilianCF" <MaximilianCF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Sun, 09 Nov 2025 15:47:13 +0000
Message-ID: <459872.rc2508130706@nixpkgs.nixlore.dev>
In-Reply-To: <459872.rc2508129750@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.rc2508129750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2508130706
X-GitHub-Login: MaximilianCF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rovium/package.nix b/pkgs/by-name/ro/rovium/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rovium";
> +  version = "0.4.0-beta";
> +
> +  src = fetchurl {
> +    url = "https://github.com/MaximilianCF/rovium-ide-nix/releases/download/v0.1.0-beta/rovium-0.4.0-amd64.deb";

Hello. Good idea. It's my first contribution so... I'll change the source asap! Thanks
