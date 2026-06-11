From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 10:18:49 +0000
Message-ID: <529449.rc3395073085@nixpkgs.nixlore.dev>
In-Reply-To: <529449.patch.511068bba9b4@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.patch.511068bba9b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3395073085
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/defaults.nix b/nixos/tests/syncthing/defaults.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    expected_path = "/tmp/syncthing-default"
> +    actual_path = config.get('path')
> +
> +    if actual_path == expected_path:
> +        machine.log(f"Success: Default folder path is correctly set to '{actual_path}'")
> +    else:
> +        raise Exception(f"Failure: Default folder path is '{actual_path}', but expected '{expected_path}'")

That's called `assert` :).
