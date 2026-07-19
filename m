From: "Blui42" <Blui42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Sun, 19 Jul 2026 21:30:48 +0000
Message-ID: <543442.rc3611390622@nixpkgs.nixlore.dev>
In-Reply-To: <543442.patch.7008741788d8@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev> <543442.patch.7008741788d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442#discussion_r3611390622
X-GitHub-Login: Blui42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -19,23 +20,35 @@
>        nullable = true;
>        example = "gnomeExtensions.gsconnect";
>      };
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;

```suggestion
      default = config.programs.kdeconnect.enable;
      defaultText = lib.literalExpression "config.programs.kdeconnect.enable"
```
