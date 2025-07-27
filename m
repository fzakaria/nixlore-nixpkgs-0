From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfreebuds: init at 0.17.1
Date: Sun, 27 Jul 2025 08:17:05 +0000
Message-ID: <428681.rc2233857501@nixpkgs.nixlore.dev>
In-Reply-To: <428681@nixpkgs.nixlore.dev>
References: <428681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428681#discussion_r2233857501
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-freebuds/package.nix b/pkgs/by-name/op/open-freebuds/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    python3Packages.pyqt6
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    aiocmd
> +    aiohttp
> +    dbus-next
> +    pdm-backend

```suggestion

```
