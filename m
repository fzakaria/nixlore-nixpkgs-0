From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: update/fix
Date: Tue, 28 Oct 2025 11:39:25 +0000
Message-ID: <456350.rc2469215179@nixpkgs.nixlore.dev>
In-Reply-To: <456350.rc2468574108@nixpkgs.nixlore.dev>
References: <456350@nixpkgs.nixlore.dev> <456350.rc2468574108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456350#discussion_r2469215179
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
> @@ -44,26 +44,31 @@
> [...]
> +      ]
> +    )
> +  );
> +in
>  clangStdenv.mkDerivation rec {
>    pname = "openscad-unstable";
> -  version = "2025-06-04";
> +  version = "2025-10-27";

Not really, was trying for a minimal patch that builds.
