From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Fri, 27 Mar 2026 03:05:18 +0000
Message-ID: <503451.rc2998741867@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r2998741867
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  mktemp,
> +  writeShellScript,
> +  bitwig-studio6-unwrapped,
> +}:
> +stdenv.mkDerivation {
> +  inherit (bitwig-studio6-unwrapped) version;
> +
> +  pname = "bitwig-studio";

You should either name this `bitwig-studio6`, or just remove the top level `bitwig-studio` binding in `pkgs/top-level/all-packages.nix` all together.
