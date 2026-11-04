From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.whenever: 0.10.5 -> 0.11.0
Date: Wed, 04 Nov 2026 17:36:40 +0000
Message-ID: <582922.rc4471036449@nixpkgs.nixlore.dev>
In-Reply-To: <582922.rc4470058096@nixpkgs.nixlore.dev>
References: <582922@nixpkgs.nixlore.dev> <582922.rc4470058096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582922#discussion_r4471036449
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
> @@ -119,6 +119,9 @@ buildPythonPackage (finalAttrs: {
>      "certifi"
>      "python-slugify"
>      "websockets"
> +    # only used on Python >= 3.13; upstream caps below 0.11 but does not use
> +    # anything that changed

Removed, and the relax is its own commit now.
