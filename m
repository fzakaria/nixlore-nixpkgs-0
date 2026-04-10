From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableaunoir: init at 0.1-unstable-2026-03-11
Date: Fri, 10 Apr 2026 12:43:36 +0000
Message-ID: <494879.rc3064306706@nixpkgs.nixlore.dev>
In-Reply-To: <494879.patch.e760e4862787@nixpkgs.nixlore.dev>
References: <494879@nixpkgs.nixlore.dev> <494879.patch.e760e4862787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494879#discussion_r3064306706
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tableaunoir/package.nix b/pkgs/by-name/ta/tableaunoir/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      mkdir -p $out/
> +      cp -r node_modules package*.json main.js $out/
> +      cp ${tableaunoir-ws-start} $out/tableaunoir-ws
> +    '';
> +  };
> +
> +  installWebsocketServer =
> +    if !buildWebsocketServer then

check out [optionalString](https://noogle.dev/f/lib/optionalString)
