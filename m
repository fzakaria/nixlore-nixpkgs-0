From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prideflag: init at 0-unstable-2022-08-10
Date: Sun, 27 Sep 2026 16:18:19 +0000
Message-ID: <566770.rc4116048593@nixpkgs.nixlore.dev>
In-Reply-To: <566770.rc4116045409@nixpkgs.nixlore.dev>
References: <566770@nixpkgs.nixlore.dev> <566770.rc4116045409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566770#discussion_r4116048593
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prideflag/package.nix b/pkgs/by-name/pr/prideflag/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  ...
> +}:

We can drop the "..."
