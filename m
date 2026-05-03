From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: move netbox plugins to package set
Date: Sun, 03 May 2026 18:30:35 +0000
Message-ID: <515498.rc3178569131@nixpkgs.nixlore.dev>
In-Reply-To: <515498.patch.4b0c6e155f14@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev> <515498.patch.4b0c6e155f14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498#discussion_r3178569131
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10976,38 +10976,6 @@ self: super: with self; {
>  
>    netapp-ontap = callPackage ../development/python-modules/netapp-ontap { };
>  
> -  netbox-attachments = callPackage ../development/python-modules/netbox-attachments { };

We should create entries in `python-aliases.nix` and I suggest one commit per package.
