From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add settings autoGenerateKeys & autoEnrollKeys
Date: Fri, 13 Feb 2026 13:13:14 +0000
Message-ID: <486777.rc2804158484@nixpkgs.nixlore.dev>
In-Reply-To: <486777.patch.c3f0c3ec350c@nixpkgs.nixlore.dev>
References: <486777@nixpkgs.nixlore.dev> <486777.patch.c3f0c3ec350c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486777#discussion_r2804158484
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -224,6 +224,13 @@ in
>          '';
>        };
>  
> +      autoGenerateKeys = lib.mkEnableOption null // {
> +        description = "Generate keys automatically when not exists during bootloader installation";
> +      };
> +      autoEnrollKeys = lib.mkEnableOption null // {
> +        description = "Enroll automatically created keys";

```suggestion
        description = "Enroll automatically generated keys";
```
