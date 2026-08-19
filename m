From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 19 Aug 2026 17:27:04 +0000
Message-ID: <530025.rc3815253435@nixpkgs.nixlore.dev>
In-Reply-To: <530025.rc3812955225@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.rc3812955225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3815253435
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  psycopg,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "netbox-plugin-prometheus-sd";
> +  version = "1.3.0";

https://nixpkgs-update-logs.nix-community.org/netboxPlugins.netbox-plugin-prometheus-sd/2026-08-17.log

```
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation python3.14-netbox-plugin-prometheus-sd-2.0.0: ERROR: pattern from\ extras.plugins\ import\ PluginConfig doesn't match anything in file 'netbox_prometheus_sd/__init__.py'
