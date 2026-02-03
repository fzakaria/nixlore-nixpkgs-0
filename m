From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clipman: init at 3.3.3
Date: Tue, 03 Feb 2026 17:28:02 +0000
Message-ID: <484357.rc2760187010@nixpkgs.nixlore.dev>
In-Reply-To: <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
References: <484357@nixpkgs.nixlore.dev> <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484357#discussion_r2760187010
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clipman/default.nix b/pkgs/development/python-modules/clipman/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "NikitaBeloglazov";
> +    repo = finalAttrs.pname;
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-m50yxbbMBLooVQD1QYQi6QekaiQlzTHXSJIMdU+/+Rw=";
> +  };
> +  format = "pyproject";
> +  propagatedBuildInputs = [
> +    dbus-next

This is part of `dependencies` not `propatedBuildInputs`. See : https://github.com/NikitaBeloglazov/clipman/blob/main/pyproject.toml
