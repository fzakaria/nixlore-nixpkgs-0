From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lnxlink: init at 2026.9.0, with its python dependencies
Date: Tue, 06 Oct 2026 07:37:02 +0000
Message-ID: <570735.rc4192717086@nixpkgs.nixlore.dev>
In-Reply-To: <570735.patch.6f9171208aaf@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev> <570735.patch.6f9171208aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735#discussion_r4192717086
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xlib-hotkeys/default.nix b/pkgs/development/python-modules/xlib-hotkeys/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "xlib-hotkeys";
> +  version = "2024.3.0";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {

same
