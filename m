From: "asciimoth" <asciimoth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] version-cli: init at 0.1.0
Date: Thu, 02 Oct 2025 12:35:25 +0000
Message-ID: <447980.rc2398668036@nixpkgs.nixlore.dev>
In-Reply-To: <447980.rc2398659426@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev> <447980.rc2398659426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980#discussion_r2398668036
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/version-cli/package.nix b/pkgs/by-name/ve/version-cli/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {
> +  pname = "version-cli";

Pretty strange behavior but ok.
