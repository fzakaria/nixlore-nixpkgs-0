From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chipwhisperer: init at 5.7.0
Date: Thu, 06 Nov 2025 15:50:42 +0000
Message-ID: <454070.rc2499584338@nixpkgs.nixlore.dev>
In-Reply-To: <454070.patch.70285b8aaa8d@nixpkgs.nixlore.dev>
References: <454070@nixpkgs.nixlore.dev> <454070.patch.70285b8aaa8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454070#discussion_r2499584338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chipwhisperer/default.nix b/pkgs/development/python-modules/chipwhisperer/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +    SUBSYSTEMS=="usb", ATTRS{idVendor}=="2b3e", ATTRS{idProduct}=="*", TAG+="uaccess"
> +    SUBSYSTEM=="tty", ATTRS{idVendor}=="2b3e", ATTRS{idProduct}=="*", TAG+="uaccess", SYMLINK+="cw_serial%n"
> +    SUBSYSTEM=="tty", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="6124", TAG+="uaccess", SYMLINK+="cw_bootloader%n"
> +    EOF
> +  '';
> +
> +  # Check
> +

```suggestion
```
