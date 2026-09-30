From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 26.06 -> 26.09
Date: Wed, 30 Sep 2026 19:59:06 +0000
Message-ID: <566767.rc4148776074@nixpkgs.nixlore.dev>
In-Reply-To: <566767.rc4148723426@nixpkgs.nixlore.dev>
References: <566767@nixpkgs.nixlore.dev> <566767.rc4148723426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566767#discussion_r4148776074
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -15,8 +15,8 @@ let
>          flex,
>          getopt,
>          git,
> -        gnat14,
> -        gcc14,
> +        gnat15,
> +        gcc15,

Oh, I could have misunderstood the issue from above. I will test this on my computer.
