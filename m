From: "govindsi" <govindsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Fri, 14 Nov 2025 06:23:59 +0000
Message-ID: <458358.rc2525932467@nixpkgs.nixlore.dev>
In-Reply-To: <458358.rc2522890322@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev> <458358.rc2522890322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#discussion_r2525932467
X-GitHub-Login: govindsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/morse-driver/default.nix b/pkgs/os-specific/linux/morse-driver/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/MorseMicro/morse_driver/commit/366772a6801baa37171afbf4ecec103d58f97de5.patch";
> +      sha256 = "sha256-DqpPYBeeQXkXvmqvC7ltAwrFRO/rtNv+PZYd3I01H4M=";
> +    })

thanks for the review, updated.
