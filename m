From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 19 Aug 2026 12:31:04 +0000
Message-ID: <530025.rc3812942993@nixpkgs.nixlore.dev>
In-Reply-To: <530025.patch.c78d8dd4c429@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.patch.c78d8dd4c429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3812942993
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-napalm-plugin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  napalm,
> +  django,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "netbox-napalm-plugin";
> +  version = "0.3.4";

Reading https://github.com/netbox-community/netbox-napalm-plugin/releases, it seems this plugin needs to be upgraded to 0.3.5
