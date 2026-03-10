From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rmfakecloud: add dataDir option
Date: Tue, 10 Mar 2026 07:35:33 +0000
Message-ID: <496769.rc2909904858@nixpkgs.nixlore.dev>
In-Reply-To: <496769.patch.8492111d057e@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev> <496769.patch.8492111d057e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769#discussion_r2909904858
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -45,11 +45,23 @@ in
>          '';
>        };
>  
> +      dataDir = lib.mkOption {
> +        type = lib.types.str;
> +        default = "${serviceDataDir}";

(nit) useless quoting (I think)
```suggestion
        default = serviceDataDir;
```
