From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Mon, 12 Oct 2026 20:46:05 +0000
Message-ID: <563730.rc4252176691@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4174295067@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4174295067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4252176691
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = [
> +    zig
> +    pkg-config
> +    wayland-scanner
> +  ];
> +
> +  buildInputs = [
> +    wayland-scanner

This part came from me and is required for some reason. Should probably have a comment to make clear that it's not there by mistake.
