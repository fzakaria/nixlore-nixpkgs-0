From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint: modernize, update OctoPrint-FirmwareCheck version
Date: Sun, 20 Jul 2025 15:34:32 +0000
Message-ID: <426962.rc2217863909@nixpkgs.nixlore.dev>
In-Reply-To: <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
References: <426962@nixpkgs.nixlore.dev> <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426962#discussion_r2217863909
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
> @@ -15,63 +15,61 @@ let
> [...]
> -      # Built-in dependency
> -      (self: super: {
> +        # Built-in dependency
>          octoprint-firmwarecheck = self.buildPythonPackage rec {
>            pname = "OctoPrint-FirmwareCheck";
> -          version = "2021.10.11";
> -          format = "setuptools";
> +          version = "2025.5.14";

This update was needed because the currently `octoprint` requires this version (or above).
The new `pyproject = true` functionality is a bit stricter with versions than the older `format = "setuptools"` functionality.
