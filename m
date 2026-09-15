From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supervisord: init at 0.7.6
Date: Tue, 15 Sep 2026 22:06:08 +0000
Message-ID: <562073.rc4020629212@nixpkgs.nixlore.dev>
In-Reply-To: <562073.patch.e12e6c814738@nixpkgs.nixlore.dev>
References: <562073@nixpkgs.nixlore.dev> <562073.patch.e12e6c814738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562073#discussion_r4020629212
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supervisord/package.nix b/pkgs/by-name/su/supervisord/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  buildGoModule,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "supervisord";
> +  version = "0.7.4";

0.7.5 now
