From: "naotoo1" <naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prosemble: init at 2.0.0
Date: Mon, 11 May 2026 07:34:45 +0000
Message-ID: <518865.rc3217045190@nixpkgs.nixlore.dev>
In-Reply-To: <518865.rc3216430584@nixpkgs.nixlore.dev>
References: <518865@nixpkgs.nixlore.dev> <518865.rc3216430584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518865#discussion_r3217045190
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prosemble/default.nix b/pkgs/development/python-modules/prosemble/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "prosemble";
> +  version = "2.0.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-O9GQ3ExYR7i2gXp5jG1JQ/V3uq+Mf8VVQUgdSXoAx/c=";
> +  };

Done: switched to fetchFromGitHub. Force-pushed the update.
