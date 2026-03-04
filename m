From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stevenblack: add `whitelistRegex` option
Date: Wed, 04 Mar 2026 19:21:04 +0000
Message-ID: <484658.rc2885621880@nixpkgs.nixlore.dev>
In-Reply-To: <484658.patch.17d1b9abd375@nixpkgs.nixlore.dev>
References: <484658@nixpkgs.nixlore.dev> <484658.patch.17d1b9abd375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484658#discussion_r2885621880
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
> @@ -48,6 +51,21 @@ in
>        description = "Additional blocklist extensions.";
>      };
>  
> +    whitelistRegex = mkOption {
> +      type = types.listOf types.str;

```suggestion
      type = types.listOf types.nonEmptyStr;
```
