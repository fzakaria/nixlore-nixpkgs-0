From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Mon, 19 Oct 2026 00:59:20 +0000
Message-ID: <563730.rc4309530739@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4174295067@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4174295067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4309530739
X-GitHub-Login: OulipianSummer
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

Resolved in new commit
