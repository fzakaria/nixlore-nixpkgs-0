From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for DNS, VPN and network servers
Date: Sat, 03 Oct 2026 16:27:57 +0000
Message-ID: <569812.rc4173923897@nixpkgs.nixlore.dev>
In-Reply-To: <569812.rc4173829189@nixpkgs.nixlore.dev>
References: <569812@nixpkgs.nixlore.dev> <569812.rc4173829189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569812#discussion_r4173923897
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      boost
>      openssl
> -    systemd
> +    systemdLibs

same as dnsdist, yep
