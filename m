From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: add patch for CVE-2026-6893
Date: Sat, 25 Jul 2026 20:34:31 +0000
Message-ID: <545539.rc3650979052@nixpkgs.nixlore.dev>
In-Reply-To: <545539.rc3650939699@nixpkgs.nixlore.dev>
References: <545539@nixpkgs.nixlore.dev> <545539.rc3650939699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545539#discussion_r3650979052
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix
> @@ -38,6 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-2jdS7/LGuLSBBXv1R/o8yjgwdXl2l2wNbZWxq01wSb0";
>    };
>  
> +  # Patch from https://github.com/dracut-ng/dracut/commit/11577739221ff38c1fd29abbba51a6c797376ed6a included in main branch.

yes - thank you!
