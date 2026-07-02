From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iggy: init 0.8.0, nixos/iggy: init
Date: Thu, 02 Jul 2026 23:27:01 +0000
Message-ID: <519080.rc3516598998@nixpkgs.nixlore.dev>
In-Reply-To: <519080.rc3513590691@nixpkgs.nixlore.dev>
References: <519080@nixpkgs.nixlore.dev> <519080.rc3513590691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519080#discussion_r3516598998
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/iggy/package.nix b/pkgs/by-name/ig/iggy/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ hwloc ];
> +

Added, thanks.
