From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitmal: init at 1.0.2
Date: Tue, 06 Jan 2026 04:15:16 +0000
Message-ID: <477163.rc2663531118@nixpkgs.nixlore.dev>
In-Reply-To: <477163.patch.d43db730215a@nixpkgs.nixlore.dev>
References: <477163@nixpkgs.nixlore.dev> <477163.patch.d43db730215a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477163#discussion_r2663531118
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitmal/package.nix b/pkgs/by-name/gi/gitmal/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

consider switching to finalAttrs/fixed-point https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fixed-point-arguments.chapter.md

see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fo/foxglove-cli/package.nix for example

although I don't think this is formally required yet, it seems that many new packages are using it. anyways, up to you.
