From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grocy: 4.5.0 -> 4.6.0
Date: Sat, 07 Mar 2026 18:26:48 +0000
Message-ID: <497612.rc2900226909@nixpkgs.nixlore.dev>
In-Reply-To: <497612.patch.7f5ae56a4bc9@nixpkgs.nixlore.dev>
References: <497612@nixpkgs.nixlore.dev> <497612.patch.7f5ae56a4bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497612#discussion_r2900226909
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -119,6 +119,37 @@ in
>            '';
>          };
>        };
> +
> +      entryPage = mkOption {
> +        # https://github.com/grocy/grocy/blob/master/config-dist.php#L75-L78

We shouldn't point to branches, as the lines may become incorrect in the future

```suggestion
        # https://github.com/grocy/grocy/blob/v4.6.0/config-dist.php#L75-L78
```
