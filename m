From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add MDIO tools and netlink out-of-tree kernel module
Date: Thu, 30 Oct 2025 16:13:03 +0000
Message-ID: <456896.rc2478709215@nixpkgs.nixlore.dev>
In-Reply-To: <456896.rc2477375523@nixpkgs.nixlore.dev>
References: <456896@nixpkgs.nixlore.dev> <456896.rc2477375523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456896#discussion_r2478709215
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdio-netlink/default.nix b/pkgs/os-specific/linux/mdio-netlink/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  stdenv,
> +  kernel,
> +  mdio-tools,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "mdio-netlink";
> +  version = mdio-tools.version;

Sure thing, in addition to mdio-tools' version, or instead of?
