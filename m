From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Sat, 19 Sep 2026 17:08:35 +0000
Message-ID: <556193.rc4053937356@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4045981796@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4045981796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4053937356
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +        hashMode = "recursive";
> +        inherit sha256;
> +        message = ''
> +          Unfortunately, we cannot download ${name} automatically.
> +          The Metal toolchain is distributed as an Xcode component — there is no direct download URL.
> +          Please download it yourself by running the following commands:
> +
> +          1. Download Xcode_${release}_Apple_silicon.xip from Apple Developer:

Thank you, updated. Aligned with how `darwin.xcode` manages releases
