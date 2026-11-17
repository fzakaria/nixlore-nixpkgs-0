From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bluetti-modbus: init at 0.52.0
Date: Tue, 17 Nov 2026 13:31:58 +0000
Message-ID: <589297.rc4600262085@nixpkgs.nixlore.dev>
In-Reply-To: <589297.patch.8a7020ce8b10@nixpkgs.nixlore.dev>
References: <589297@nixpkgs.nixlore.dev> <589297.patch.8a7020ce8b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589297#discussion_r4600262085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2599,6 +2599,8 @@ self: super: with self; {
>  
>    bluepy-devices = callPackage ../development/python-modules/bluepy-devices { };
>  
> +  bluetti-modbus = callPackage ../development/python-modules/bluetti-modbus { };

That needs to be sorted differently to the CI and the hass test is failing
