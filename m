From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Tue, 16 Dec 2025 17:34:36 +0000
Message-ID: <470777.rc2624162499@nixpkgs.nixlore.dev>
In-Reply-To: <470777.rc2620801760@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.rc2620801760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2624162499
X-GitHub-Login: DieracDelta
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

Sounds good, let drop it
