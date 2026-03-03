From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: init at 3.0.1
Date: Tue, 03 Mar 2026 23:54:42 +0000
Message-ID: <490382.rc2881080488@nixpkgs.nixlore.dev>
In-Reply-To: <490382.patch.8451acab4f07@nixpkgs.nixlore.dev>
References: <490382@nixpkgs.nixlore.dev> <490382.patch.8451acab4f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490382#discussion_r2881080488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxbox/package.nix b/pkgs/by-name/tu/tuxbox/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    bleak
> +    evdev
> +    pyserial
> +    pyside6
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
```
python packages already have an update script per default
