From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tabbyapi: init module
Date: Tue, 10 Mar 2026 14:52:00 +0000
Message-ID: <498281.rc2912347707@nixpkgs.nixlore.dev>
In-Reply-To: <498281.patch.7bb012784d73@nixpkgs.nixlore.dev>
References: <498281@nixpkgs.nixlore.dev> <498281.patch.7bb012784d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498281#discussion_r2912347707
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tabbyapi.nix b/nixos/modules/services/web-apps/tabbyapi.nix
> @@ -0,0 +1,222 @@
> [...]
> +                };
> +              };
> +            };
> +          };
> +
> +          model = lib.mkOption {
> +            description = "Model loading configuration.";
> +            default = { };

same as before
```suggestion
```
