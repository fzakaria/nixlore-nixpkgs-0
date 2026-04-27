From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Mon, 27 Apr 2026 02:07:42 +0000
Message-ID: <443108.rc3144592954@nixpkgs.nixlore.dev>
In-Reply-To: <443108.patch.2da27b8c58f1@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.patch.2da27b8c58f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r3144592954
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumpyara/package.nix b/pkgs/by-name/du/dumpyara/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    lz4
> +    protobuf5
> +    py7zr
> +    sebaubuntu-libs
> +    zstandard
> +  ];
> +
> +  makeWrapperArgs = [

I think you need these to be split out instead of one big string
