From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.lxc: fix lxc test and move to runTestOn
Date: Mon, 10 Nov 2025 23:35:20 +0000
Message-ID: <460219.rc2512323537@nixpkgs.nixlore.dev>
In-Reply-To: <460219.rc2508499228@nixpkgs.nixlore.dev>
References: <460219@nixpkgs.nixlore.dev> <460219.rc2508499228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460219#discussion_r2512323537
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-instance-common.nix b/nixos/modules/virtualisation/lxc-instance-common.nix
> @@ -27,7 +27,7 @@
>    services.openssh.startWhenNeeded = lib.mkDefault true;
>  
>    # As this is intended as a standalone image, undo some of the minimal profile stuff
> -  documentation.enable = lib.mkDefault true;
> -  documentation.nixos.enable = lib.mkDefault true;
> +  documentation.enable = lib.mkOverride 890 true;
> +  documentation.nixos.enable = lib.mkOverride 890 true;

Non-blocking: comment this?
