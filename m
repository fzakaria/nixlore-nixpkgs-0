From: "claraphyll" <claraphyll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] age-plugin-fido2prf: init at 0.3.0
Date: Thu, 19 Mar 2026 13:40:11 +0000
Message-ID: <499912.rc2960128585@nixpkgs.nixlore.dev>
In-Reply-To: <499912.rc2950407084@nixpkgs.nixlore.dev>
References: <499912@nixpkgs.nixlore.dev> <499912.rc2950407084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499912#discussion_r2960128585
X-GitHub-Login: claraphyll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-fido2prf/package.nix b/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  libfido2,
> +}:
> +buildGoModule (finalAttrs: rec {

makes sense, thanks for the review
