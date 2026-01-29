From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clipman: init at 3.3.3
Date: Thu, 29 Jan 2026 09:22:40 +0000
Message-ID: <484357.rc2740693005@nixpkgs.nixlore.dev>
In-Reply-To: <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
References: <484357@nixpkgs.nixlore.dev> <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484357#discussion_r2740693005
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clipman/default.nix b/pkgs/development/python-modules/clipman/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-m50yxbbMBLooVQD1QYQi6QekaiQlzTHXSJIMdU+/+Rw=";
> +  };
> +  format = "pyproject";
> +  propagatedBuildInputs = [
> +    dbus-next
> +  ];
> +  nativeBuildInputs = [
> +    setuptools-scm

This is part of build-system. See: https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function
And: https://github.com/NikitaBeloglazov/clipman/blob/main/pyproject.toml
