From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Thu, 18 Sep 2025 15:16:36 +0000
Message-ID: <443122.rc2359841633@nixpkgs.nixlore.dev>
In-Reply-To: <443122.rc2351265360@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev> <443122.rc2351265360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#discussion_r2359841633
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
> @@ -105,3 +105,58 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
> [...]
> +```nix
> +  rtl8821cu = callPackage ../os-specific/linux/rtl8821cu { };
> +```
> +
> +::: {.note}
> +Kernel modules should NOT be in `by-name` scope or be imported in `pkgs/top-level/all-packages.nix`.
> +Top level attributes like `kernel`, `kernelModuleMakeFlags`, `buildKernelModule` are not available there.
> +:::

Done.
