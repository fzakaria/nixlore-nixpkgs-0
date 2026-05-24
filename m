From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa-demos: split out essential utilities as mesa-utils
Date: Sun, 24 May 2026 13:05:48 +0000
Message-ID: <519946.rc3294626090@nixpkgs.nixlore.dev>
In-Reply-To: <519946.rc3237985848@nixpkgs.nixlore.dev>
References: <519946@nixpkgs.nixlore.dev> <519946.rc3237985848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519946#discussion_r3294626090
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesa-utils/package.nix b/pkgs/by-name/me/mesa-utils/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "mesa-utils";
> +  inherit (mesa-demos) version;
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [ lndir ];

Thanks for heads-up, converted to symlinkJoin
