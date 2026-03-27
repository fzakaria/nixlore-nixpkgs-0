From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manifestoo-core: add changelog location
Date: Fri, 27 Mar 2026 09:39:20 +0000
Message-ID: <503976.rc2999961197@nixpkgs.nixlore.dev>
In-Reply-To: <503976.patch.2d4cd5a04f51@nixpkgs.nixlore.dev>
References: <503976@nixpkgs.nixlore.dev> <503976.patch.2d4cd5a04f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503976#discussion_r2999961197
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manifestoo-core/default.nix b/pkgs/development/python-modules/manifestoo-core/default.nix
> @@ -22,6 +22,7 @@ buildPythonPackage rec {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> +    changelog = "https://github.com/acsone/manifestoo-core/blob/main/HISTORY.rst";

Would `https://github.com/acsone/manifestoo-core/blob/v${version}/HISTORY.rst` be preferred? Like mentioned in the nixpkgs manual: https://nixos.org/manual/nixpkgs/stable/#var-meta-changelog
