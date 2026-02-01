From: "mfocko" <mfocko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Sun, 01 Feb 2026 19:25:09 +0000
Message-ID: <485993.rc2751844339@nixpkgs.nixlore.dev>
In-Reply-To: <485993.rc2751820796@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev> <485993.rc2751820796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#discussion_r2751844339
X-GitHub-Login: mfocko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tft-cli/package.nix b/pkgs/by-name/tf/tft-cli/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  fetchFromGitLab,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonPackage(finalAttrs: {

thx
