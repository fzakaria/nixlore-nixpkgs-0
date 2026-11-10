From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.efa: init at 3.4.0
Date: Tue, 10 Nov 2026 01:39:43 +0000
Message-ID: <585839.rc4520149586@nixpkgs.nixlore.dev>
In-Reply-To: <585839.patch.76bd7b9e8dff@nixpkgs.nixlore.dev>
References: <585839@nixpkgs.nixlore.dev> <585839.patch.76bd7b9e8dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585839#discussion_r4520149586
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/efa/default.nix b/pkgs/os-specific/linux/efa/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    description = "Amazon Elastic Fabric Adapter (EFA) driver for Linux";
> +    homepage = "https://github.com/amzn/amzn-drivers";
> +    license = with lib.licenses; [
> +      bsd2
> +      gpl2Only
> +    ];
> +    maintainers = with lib.maintainers; [
> +      sielicki

Lmk and I can remove you from the maintainer list. Just thought you might be interested @sielicki
