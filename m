From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nilearn: 0.13.1 -> 0.14.0, unbreak
Date: Sun, 16 Aug 2026 13:04:52 +0000
Message-ID: <552801.rc3791809831@nixpkgs.nixlore.dev>
In-Reply-To: <552801.patch.76b600913fe4@nixpkgs.nixlore.dev>
References: <552801@nixpkgs.nixlore.dev> <552801.patch.76b600913fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552801#discussion_r3791809831
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
> @@ -42,6 +43,8 @@ buildPythonPackage (finalAttrs: {
>        --replace-fail " --template=maint_tools/templates/index.html" ""
>    '';
>  
> +  strictDeps = true;
> +

You can remove this one, it's on by default when using `buildPython{Package,Application}`.
