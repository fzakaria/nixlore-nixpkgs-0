From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redisvl: init at 0.19.0
Date: Sat, 02 May 2026 16:05:01 +0000
Message-ID: <515745.rc3176874403@nixpkgs.nixlore.dev>
In-Reply-To: <515745.patch.82ffc507e447@nixpkgs.nixlore.dev>
References: <515745@nixpkgs.nixlore.dev> <515745.patch.82ffc507e447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515745#discussion_r3176874403
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "redisvl";
> +  version = "0.18.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";

To be checked: I don't think this is relevant nowadays.
