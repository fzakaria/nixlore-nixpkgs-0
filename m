From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Wed, 07 Oct 2026 13:44:44 +0000
Message-ID: <569250.rc4207651861@nixpkgs.nixlore.dev>
In-Reply-To: <569250.patch.009a9b0941ad@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev> <569250.patch.009a9b0941ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250#discussion_r4207651861
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -594,6 +611,10 @@ def install_bootloader() -> None:
>          # {config("distroName")} boot entries start here
>      """)
>  
> +    config_file += config_entry(
> +        1, current_system_boot_spec, str(config("distroName")), None

Please extract the time string for the stable entry and add it here.
