From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Fri, 07 Aug 2026 15:59:55 +0000
Message-ID: <549889.rc3737062463@nixpkgs.nixlore.dev>
In-Reply-To: <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
References: <549889@nixpkgs.nixlore.dev> <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549889#discussion_r3737062463
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -31,15 +30,11 @@ rustPlatform.buildRustPackage {
> [...]
>    ];
>  
>    env.OPENSSL_NO_VENDOR = true;
>  
> -  # Several checks panic
> -  # Skipping individual checks causes failure as `--skip` flags
> -  # end up passed to executing `hayabusa`
> -  # > error: unexpected argument '--skip' found

Why was the comment removed? If you'd like to remove the comment, that can be done in a separate commit.
