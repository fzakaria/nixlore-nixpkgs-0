From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/amazon-image: size the image to its contents and record how to register it
Date: Thu, 19 Nov 2026 10:17:13 +0000
Message-ID: <589731.rc4627253596@nixpkgs.nixlore.dev>
In-Reply-To: <589731.patch.2ea0dfe5723b@nixpkgs.nixlore.dev>
References: <589731@nixpkgs.nixlore.dev> <589731.patch.2ea0dfe5723b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589731#discussion_r4627253596
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -234,13 +259,92 @@ in
>        default = "vpc";
>        description = "The image format to output";
>      };
> +
> +    registerImage = mkOption {

bikeshed do we just call this `settings` ? RFC42 stylo
