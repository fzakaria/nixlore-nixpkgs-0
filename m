From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.horizon-card: init at 1.4.0
Date: Fri, 13 Mar 2026 23:55:38 +0000
Message-ID: <498692.rc2934265912@nixpkgs.nixlore.dev>
In-Reply-To: <498692.patch.c20928c6919a@nixpkgs.nixlore.dev>
References: <498692@nixpkgs.nixlore.dev> <498692.patch.c20928c6919a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498692#discussion_r2934265912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  yarn-berry,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Could probably use `stdenvNoCC` but not sure if that's any better
