From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bichon: init at 0.3.7
Date: Sat, 07 Feb 2026 18:34:03 +0000
Message-ID: <485345.rc2777912426@nixpkgs.nixlore.dev>
In-Reply-To: <485345.rc2774293565@nixpkgs.nixlore.dev>
References: <485345@nixpkgs.nixlore.dev> <485345.rc2774293565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485345#discussion_r2777912426
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  nativeBuildInputs = [
> +    pkgconf
> +    git
> +  ];
> +
> +  buildInputs = [ openssl ];
> +
> +  bichon-web = stdenvNoCC.mkDerivation (finalAttrs': {

Thanks, this is an oversight. I adapted the basic package layout from `qui` but missed a part of it that used `finalAttrs'`. I'll push the updated version in a bit. (It doesn't make a huge difference anyways)
