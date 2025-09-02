From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] liboprf: 0.8.0 -> 0.9.2; python313Packages.ble-serial: init at 3.0.0
Date: Tue, 02 Sep 2025 16:47:33 +0000
Message-ID: <439603.rc2316646698@nixpkgs.nixlore.dev>
In-Reply-To: <439603.r3177385403@nixpkgs.nixlore.dev>
References: <439603@nixpkgs.nixlore.dev> <439603.r3177385403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439603#discussion_r2316646698
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11302,6 +11302,8 @@ with pkgs;
>      pinentry = pinentry-curses;
>    };
>  
> +  ble-serial = with python3Packages; toPythonApplication ble-serial;

also, I believe the correct way to do this now is just to create an entry in `by-name/bl/ble-serial` with the same line. See https://github.com/NixOS/nixpkgs/pull/434619/files
