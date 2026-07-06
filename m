From: "zhouringer" <zhouringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Mon, 06 Jul 2026 17:53:39 +0000
Message-ID: <534637.rc3531017332@nixpkgs.nixlore.dev>
In-Reply-To: <534637.patch.d4736abacc30@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev> <534637.patch.d4736abacc30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637#discussion_r3531017332
X-GitHub-Login: zhouringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -8,6 +8,7 @@
>  with lib;
>  let
>    cfg = config.virtualisation.azureImage;
> +  defaultConfigFile = ./azure-config-user.nix;

```suggestion
```
