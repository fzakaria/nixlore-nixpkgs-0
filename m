From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Tue, 31 Mar 2026 23:52:10 +0000
Message-ID: <503451.rc3019025748@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3019025748
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  writeShellScript,
> +  makeBinaryWrapper,
> +  bitwig-studio6-unwrapped,
> +}:
> +stdenvNoCC.mkDerivation {
> +  inherit (bitwig-studio6-unwrapped) version;
> +
> +  pname = "bitwig-studio";

The `pname` should be the same as the name in the file path under `pkgs/by-name`.
