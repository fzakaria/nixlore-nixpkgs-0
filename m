From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for desktop and administration tools
Date: Mon, 05 Oct 2026 09:28:06 +0000
Message-ID: <569820.rc4182512221@nixpkgs.nixlore.dev>
In-Reply-To: <569820.rc4182094882@nixpkgs.nixlore.dev>
References: <569820@nixpkgs.nixlore.dev> <569820.rc4182094882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569820#discussion_r4182512221
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
> @@ -189,7 +189,7 @@ stdenv.mkDerivation rec {
>          name = "virt-secret-init-encryption-sh";
>          runtimeInputs = [
>            coreutils
> -          systemd
> +          systemdLibs

Indeed, this is a missed one.
