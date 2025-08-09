From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Sat, 09 Aug 2025 02:02:03 +0000
Message-ID: <432031.rc2264195049@nixpkgs.nixlore.dev>
In-Reply-To: <432031.rc2264182104@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.rc2264182104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r2264195049
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  installShellFiles,
> +  stdenv,
> +  testers,
> +  flytectl,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "flytectl";
> +  version = "0.9.5";

Usually we don't bump to beta releases, but I think updating to 1.15.3 makes sense
