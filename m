From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] liboprf: 0.8.0 -> 0.9.2; python313Packages.ble-serial: init at 3.0.0
Date: Tue, 02 Sep 2025 17:35:15 +0000
Message-ID: <439603.rc2316745450@nixpkgs.nixlore.dev>
In-Reply-To: <439603.rc2316646698@nixpkgs.nixlore.dev>
References: <439603@nixpkgs.nixlore.dev> <439603.rc2316646698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439603#discussion_r2316745450
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11302,6 +11302,8 @@ with pkgs;
>      pinentry = pinentry-curses;
>    };
>  
> +  ble-serial = with python3Packages; toPythonApplication ble-serial;

Great, thanks.
