From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifitui : init at 0.7.1
Date: Sun, 02 Nov 2025 17:59:54 +0000
Message-ID: <452665.rc2484932521@nixpkgs.nixlore.dev>
In-Reply-To: <452665.rc2442660498@nixpkgs.nixlore.dev>
References: <452665@nixpkgs.nixlore.dev> <452665.rc2442660498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2484932521
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifitui/package.nix b/pkgs/by-name/wi/wifitui/package.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub
> +}: buildGoModule rec {
> +  pname = "wifitui";
> +  version = "unstable";

Nix aspires to be reproduceable, which means package derivations have to be fixed to specific versions. As a consequence, this means it does need to be updated periodically.
