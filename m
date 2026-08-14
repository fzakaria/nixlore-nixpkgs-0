From: "Q00" <Q00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros-ai: init at 0.51.1
Date: Fri, 14 Aug 2026 05:38:51 +0000
Message-ID: <551171.rc3781370214@nixpkgs.nixlore.dev>
In-Reply-To: <551171.rc3756272433@nixpkgs.nixlore.dev>
References: <551171@nixpkgs.nixlore.dev> <551171.rc3756272433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551171#discussion_r3781370214
X-GitHub-Login: Q00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouroboros-ai/package.nix b/pkgs/by-name/ou/ouroboros-ai/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchPypi,
> +  nix-update-script,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

Applied thanks
