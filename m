From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-vpn: init darwin at 6.4.0
Date: Sat, 14 Mar 2026 00:37:00 +0000
Message-ID: <493265.rc2934351874@nixpkgs.nixlore.dev>
In-Reply-To: <493265.patch.4d82c9269efc@nixpkgs.nixlore.dev>
References: <493265@nixpkgs.nixlore.dev> <493265.patch.4d82c9269efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493265#discussion_r2934351874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/package.nix b/pkgs/by-name/pr/proton-vpn/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  stdenv,
> +  callPackage,
> +}:
> +let
> +  meta = {
> +    description = "Official Proton VPN client";
> +    homepage = "https://protonvpn.com/";
> +    license = lib.licenses.gpl3;

gp3Only or gpl3Plus?
