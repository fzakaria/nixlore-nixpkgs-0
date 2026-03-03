From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add uefi support
Date: Tue, 03 Mar 2026 05:12:43 +0000
Message-ID: <477645.rc2876132398@nixpkgs.nixlore.dev>
In-Reply-To: <477645.patch.9f605ca95e57@nixpkgs.nixlore.dev>
References: <477645@nixpkgs.nixlore.dev> <477645.patch.9f605ca95e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477645#discussion_r2876132398
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -109,6 +109,10 @@ let
>      "aarch64-windows"
>      "x86_64-windows"
>      "i686-windows"
> +
> +    # UEFI
> +    "aarch64-uefi"

Fyi, aarch64-uefi doesn't work until Clang gets it (https://github.com/llvm/llvm-project/pull/136247)
