From: "ytausch" <ytausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octo-sts: init at 0.12.0
Date: Sun, 11 Oct 2026 21:44:26 +0000
Message-ID: <566237.rc4243349401@nixpkgs.nixlore.dev>
In-Reply-To: <566237.rc4239358374@nixpkgs.nixlore.dev>
References: <566237@nixpkgs.nixlore.dev> <566237.rc4239358374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566237#discussion_r4243349401
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octo-sts/package.nix b/pkgs/by-name/oc/octo-sts/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  buildGoLatestModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoLatestModule (finalAttrs: {

fixed and bumped to latest 0.12.0!
