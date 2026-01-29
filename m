From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clipman: init at 3.3.3
Date: Thu, 29 Jan 2026 09:22:33 +0000
Message-ID: <484357.rc2740692620@nixpkgs.nixlore.dev>
In-Reply-To: <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
References: <484357@nixpkgs.nixlore.dev> <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484357#discussion_r2740692620
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clipman/default.nix b/pkgs/development/python-modules/clipman/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  dbus-next,
> +  setuptools-scm,
> +}:
> +
> +buildPythonPackage rec {

You should use finalAttrs pattern instead. See: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
Ex: [483105](https://github.com/NixOS/nixpkgs/pull/483105/changes#diff-c0d8e594cea3c841ecd9f4c0823db4703c4f14860f42faf51b4099ef02f0aa78)
