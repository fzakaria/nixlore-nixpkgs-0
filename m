From: "zhouringer" <zhouringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Mon, 06 Jul 2026 17:55:48 +0000
Message-ID: <534637.rc3531029887@nixpkgs.nixlore.dev>
In-Reply-To: <534637.patch.164ff1362ac6@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev> <534637.patch.164ff1362ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637#discussion_r3531029887
X-GitHub-Login: zhouringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -46,6 +58,16 @@ in
>    ];
>  
>    options.amazonImage = {
> +    configFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;

```suggestion
      type = types.path;
      default = defaultConfigFile;
```
