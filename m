From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add MDIO tools and netlink out-of-tree kernel module
Date: Thu, 30 Oct 2025 10:25:34 +0000
Message-ID: <456896.rc2477375523@nixpkgs.nixlore.dev>
In-Reply-To: <456896.patch.9bdf1311eeae@nixpkgs.nixlore.dev>
References: <456896@nixpkgs.nixlore.dev> <456896.patch.9bdf1311eeae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456896#discussion_r2477375523
X-GitHub-Login: Ma27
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

I know that this is more inconsistent than I'd like, but can you add `kernel.version` as a suffix, please?
