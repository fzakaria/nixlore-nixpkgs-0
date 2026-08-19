From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 19 Aug 2026 23:22:13 +0000
Message-ID: <530025.rc3817460420@nixpkgs.nixlore.dev>
In-Reply-To: <530025.rc3812942993@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.rc3812942993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3817460420
X-GitHub-Login: jcollie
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

Done.
