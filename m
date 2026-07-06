From: "zhouringer" <zhouringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Mon, 06 Jul 2026 17:54:09 +0000
Message-ID: <534637.rc3531020275@nixpkgs.nixlore.dev>
In-Reply-To: <534637.patch.d4736abacc30@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev> <534637.patch.d4736abacc30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637#discussion_r3531020275
X-GitHub-Login: zhouringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -38,6 +39,16 @@ in
>        '';
>      };
>  
> +    configFile = mkOption {
> +      type = with types; nullOr path;
> +      default = null;

```suggestion
      type = types.path;
      default = ./azure-config-user.nix;
```
