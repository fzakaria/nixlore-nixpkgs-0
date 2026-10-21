From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Wed, 21 Oct 2026 11:11:37 +0000
Message-ID: <571504.rc4336082264@nixpkgs.nixlore.dev>
In-Reply-To: <571504.rc4335094676@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.rc4335094676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4336082264
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  openvpn,
> +  gzip,
> +  killall,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "htb-toolkit";
> +  version = "1.0.0-unstable-2026-07-14";

Fixed
