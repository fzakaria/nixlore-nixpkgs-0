From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.obspy: 1.4.2-unstable-2025-08-21 -> 1.5.1
Date: Tue, 15 Sep 2026 23:13:27 +0000
Message-ID: <563593.rc4021036054@nixpkgs.nixlore.dev>
In-Reply-To: <563593.patch.a2a2401bb189@nixpkgs.nixlore.dev>
References: <563593@nixpkgs.nixlore.dev> <563593.patch.a2a2401bb189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563593#discussion_r4021036054
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/obspy/default.nix b/pkgs/development/python-modules/obspy/default.nix
> @@ -40,18 +56,54 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    ''
> +      cd "$TMPDIR"
> +    '';
> +
> +  pytestFlags = [
> +    "--pyargs"
> +    "obspy"
> +  ];

What's this?
