From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Thu, 25 Jun 2026 15:01:20 +0000
Message-ID: <533429.rc3475410191@nixpkgs.nixlore.dev>
In-Reply-To: <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev> <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#discussion_r3475410191
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-daemon-reexec-dbus.nix b/nixos/tests/nspawn-daemon-reexec-dbus.nix
> @@ -0,0 +1,83 @@
> [...]
> +# errored `Failed to connect to bus: Transport endpoint is not connected`.
> +{ ... }:
> +{
> +  name = "nspawn-daemon-reexec-dbus";
> +
> +  # nspawn containers need a uid-range / pid 0 in the build sandbox, which is
> +  # disabled on Hydra by default (mirrors nixos/tests/nixos-test-driver/containers.nix).
> +  meta.hydraPlatforms = [ ];

no it isn't.
