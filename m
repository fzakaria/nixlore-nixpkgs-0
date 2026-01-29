From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Thu, 29 Jan 2026 13:35:44 +0000
Message-ID: <484447.rc2741686831@nixpkgs.nixlore.dev>
In-Reply-To: <484447.rc2737281594@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev> <484447.rc2737281594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#discussion_r2741686831
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  cmake,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "real-ladybug";
> +  version = "0.14.1";
> +
> +  src = fetchPypi {

I understand but I think it's better fetching it from source, and not to rely on another package manager. If the project moves away from Github then we will figure it out when the time comes.
