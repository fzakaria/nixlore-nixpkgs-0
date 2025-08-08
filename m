From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/byedpi: init
Date: Fri, 08 Aug 2025 14:10:20 +0000
Message-ID: <431963.rc2263100800@nixpkgs.nixlore.dev>
In-Reply-To: <431963@nixpkgs.nixlore.dev>
References: <431963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431963#discussion_r2263100800
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/byedpi.nix b/nixos/modules/services/networking/byedpi.nix
> @@ -0,0 +1,53 @@
> [...]
> +        [
> +          "--split 1"
> +          "--disorder 3+s"
> +          "--mod-http=h,d"
> +          "--auto=torst"
> +          "--tlsrec 1+s"
> +        ]
> +      '';

```suggestion
      example = [
          "--split"
          "1"
          "--disorder"
          "3+s"
          "--mod-http=h,d"
          "--auto=torst"
          "--tlsrec"
          "1+s"
        ];
```
1. example doesn't have to be a string, these simple types can also be used
2. separate attrs should remain separate
