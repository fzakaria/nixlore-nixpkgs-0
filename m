From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 08:05:12 +0000
Message-ID: <541746.rc3593652040@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3588917355@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3588917355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3593652040
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -334,7 +345,11 @@ buildPythonPackage (finalAttrs: {
> [...]
>          };
>          limit = { };
> -        listenbrainz = { };
> +        listenbrainz.singlePluginTestConfig = ''
> +          listenbrainz:
> +            token: test
> +            username: test
> +        '';

Commit fixed up with this change.
