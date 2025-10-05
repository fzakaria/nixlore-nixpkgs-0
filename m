From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-backend: init at 0.1.3
Date: Sun, 05 Oct 2025 05:49:31 +0000
Message-ID: <447753.rc2404298887@nixpkgs.nixlore.dev>
In-Reply-To: <447753.patch.2b2f2574bf36@nixpkgs.nixlore.dev>
References: <447753@nixpkgs.nixlore.dev> <447753.patch.2b2f2574bf36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447753#discussion_r2404298887
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-backend/package.nix b/pkgs/by-name/te/terraform-backend/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

consider using finalAttrs, but not required
