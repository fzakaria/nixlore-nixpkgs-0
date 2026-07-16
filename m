From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 09:37:08 +0000
Message-ID: <541746.rc3594271158@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3594271158
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -425,6 +444,8 @@ buildPythonPackage (finalAttrs: {
>                enable = !disableAllPlugins;
>                builtin = false;
>                propagatedBuildInputs = [ ];
> +              singlePluginTestConfig = { };
> +              singlePluginTestSetup = "";

Sorry I realized it just now, but it'd be a bit more Nix-idiomatic to use a `singlePluginTest.{config,setup}` attribute set.
