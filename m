From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Sun, 23 Aug 2026 03:23:21 +0000
Message-ID: <530025.rc3837608734@nixpkgs.nixlore.dev>
In-Reply-To: <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3837608734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
> @@ -139,6 +139,9 @@ py.pkgs.buildPythonApplication rec {
>      description = "IP address management (IPAM) and data center infrastructure management (DCIM) tool";
>      mainProgram = "netbox";
>      license = lib.licenses.asl20;
> +    knownVulnerabilities = [

As shame that it now vanishes from the cache ....
