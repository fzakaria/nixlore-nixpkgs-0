From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 20:48:11 +0000
Message-ID: <470777.rc2620801760@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.781714f23056@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.781714f23056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620801760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
> @@ -32,6 +32,8 @@ buildPythonPackage rec {
>      description = "Open source grammar and typographic corrector for the French language";
>      homepage = "https://grammalecte.net";
>      license = lib.licenses.gpl3Only;
> +    # https no longer works -- certs expired
> +    insecure = true;

That does not exist. Maybe we just drop the package instead?
