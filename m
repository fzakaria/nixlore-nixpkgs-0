From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Fri, 23 Oct 2026 15:10:14 +0000
Message-ID: <506626.rc4361046791@nixpkgs.nixlore.dev>
In-Reply-To: <506626.patch.b5ff83e0a2ac@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev> <506626.patch.b5ff83e0a2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#discussion_r4361046791
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
> @@ -0,0 +1,165 @@
> [...]
> +          XML configuration file passed to the daemon with `--config`.
> +          It takes precedence over the platform configuration files in `/etc/intel_lpmd`,
> +          so {option}`services.intel-lpmd.configOverrides` has no effect when this is set.
> +          Process classification rules are still loaded from `/etc/intel_lpmd`.
> +        '';
> +      };
> +
> +      configFiles = lib.mkOption {

a bit ambiguous with `configFile`/`configFiles`, maybe rename it?
