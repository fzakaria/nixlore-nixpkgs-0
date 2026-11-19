From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Thu, 19 Nov 2026 17:34:43 +0000
Message-ID: <505505.rc4632617996@nixpkgs.nixlore.dev>
In-Reply-To: <505505.patch.41f9d4c4f35c@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev> <505505.patch.41f9d4c4f35c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#discussion_r4632617996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -105,6 +158,17 @@ in
>        example = "@hourly";
>      };
>  
> +    tz = lib.mkOption {
> +      type = lib.types.str;
> +      default = "UTC";

```suggestion
      default = config.time.timeZone;
```
