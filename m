From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Thu, 04 Dec 2025 19:24:05 +0000
Message-ID: <465906.rc2590295571@nixpkgs.nixlore.dev>
In-Reply-To: <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2590295571
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -35,6 +35,9 @@ let
>    };
>  
>    userbornConfigJson = pkgs.writeText "userborn.json" (builtins.toJSON userbornConfig);
> +  userbornStaticFiles =
> +    pkgs.runCommand "static userborn" { }

```suggestion
    pkgs.runCommand "static-userborn" { }
```
