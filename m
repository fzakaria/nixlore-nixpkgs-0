From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for desktop and administration tools
Date: Sat, 14 Nov 2026 20:49:12 +0000
Message-ID: <569820.rc4575586087@nixpkgs.nixlore.dev>
In-Reply-To: <569820.rc4182094882@nixpkgs.nixlore.dev>
References: <569820@nixpkgs.nixlore.dev> <569820.rc4182094882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569820#discussion_r4575586087
X-GitHub-Login: nikstur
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

I'd say get rid of this one and the we can get the others merged.
