From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/azure-image: add additionalSize option
Date: Wed, 25 Feb 2026 08:42:13 +0000
Message-ID: <485252.rc2851628029@nixpkgs.nixlore.dev>
In-Reply-To: <485252.patch.f5a7fef44aeb@nixpkgs.nixlore.dev>
References: <485252@nixpkgs.nixlore.dev> <485252.patch.f5a7fef44aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485252#discussion_r2851628029
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -67,6 +67,16 @@ in
> [...]
>      };
> +
> +    additionalSpace = mkOption {
> +      type = types.str;
> +      default = "512M";
> +      example = "2048M";
> +      description = ''
> +        additional disk space to be added to the image if diskSize "auto"

additional -> Additional
