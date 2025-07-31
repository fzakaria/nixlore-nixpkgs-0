From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: add jq to PATH
Date: Thu, 31 Jul 2025 13:21:34 +0000
Message-ID: <429759.rc2245386698@nixpkgs.nixlore.dev>
In-Reply-To: <429759.rc2245377300@nixpkgs.nixlore.dev>
References: <429759@nixpkgs.nixlore.dev> <429759.rc2245377300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429759#discussion_r2245386698
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -45,6 +45,9 @@
>      # Some compression/archiver tools.
>      pkgs.unzip
>      pkgs.zip
> +
> +    # Some utilities
> +    pkgs.jq # needed for closureInfo and disko without deps

Mentioning closureInfo was an omission. I guess mentioned disko in the commit message is probably good enough.

Updated.
