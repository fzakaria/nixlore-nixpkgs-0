From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: add xtensa + esp
Date: Thu, 06 Aug 2026 06:20:27 +0000
Message-ID: <537158.rc3726368062@nixpkgs.nixlore.dev>
In-Reply-To: <537158.rc3536569060@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev> <537158.rc3536569060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158#discussion_r3726368062
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -228,6 +228,11 @@ rec {
>      libc = "newlib";
>    };
>  
> +  xtensa-esp-elf = {
> +    config = "xtensa-esp-elf";

I decided to add both, as the esp line is used by Espressif’s toolchain (which I would like to package)
