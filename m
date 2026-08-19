From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 19 Aug 2026 12:32:53 +0000
Message-ID: <530025.rc3812955225@nixpkgs.nixlore.dev>
In-Reply-To: <530025.patch.91a42a817c31@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.patch.91a42a817c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3812955225
X-GitHub-Login: minijackson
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

Could you upgrade to [v2.0.0](https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v2.0.0)? I think 1.3.0 was released very close to the NetBox 4.6.0 release, so it might have not been updated for 4.6.0 support.
