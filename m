From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Fri, 27 Mar 2026 18:09:09 +0000
Message-ID: <495256.rc3002466663@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r3002466663
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,137 @@
> [...]
> +          };
> +        };
> +      };
> +      default = { };
> +      example = lib.literalExpression ''
> +        {
> +          REQUEST_TIMEOUT = "3000";
> +          REQUEST_RETRY = "10";

```suggestion
          REQUEST_RETRY = "10";
          PUPPETEER_EXECUTABLE_PATH = "${pkgs.chromium}/bin/chromium";
```
