From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyturn: convert to modular service
Date: Sat, 04 Apr 2026 15:55:31 +0000
Message-ID: <506645.rc3035728858@nixpkgs.nixlore.dev>
In-Reply-To: <506645.patch.019037c33297@nixpkgs.nixlore.dev>
References: <506645@nixpkgs.nixlore.dev> <506645.patch.019037c33297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506645#discussion_r3035728858
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/service.nix b/pkgs/by-name/ea/easytier/service.nix
> @@ -0,0 +1,111 @@
> [...]
> +  lib,
> +  config,
> +  options,
> +  name,
> +  ...
> +}:
> +
> +with lib;

and here
