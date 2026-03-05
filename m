From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 04:07:46 +0000
Message-ID: <496047.rc2887471404@nixpkgs.nixlore.dev>
In-Reply-To: <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2887471404
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/kiwix-serve.nix b/nixos/modules/services/misc/kiwix-serve.nix
> @@ -0,0 +1,173 @@
> [...]
> +
> +      libraryPath = lib.mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "/data/library.xml";
> +        description = ''
> +          An XML library file listing ZIM files to serve.
> +          For more information, see <https://wiki.kiwix.org/wiki/Kiwix-manage>

Note that this is exclusive with the `library` option.
