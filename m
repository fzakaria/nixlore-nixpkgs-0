From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition: build in cuda release
Date: Fri, 19 Sep 2025 20:41:08 +0000
Message-ID: <444417.rc2364488247@nixpkgs.nixlore.dev>
In-Reply-To: <444417.rc2364462016@nixpkgs.nixlore.dev>
References: <444417@nixpkgs.nixlore.dev> <444417.rc2364462016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444417#discussion_r2364488247
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -90,6 +90,10 @@ let
>        firefox-unwrapped = linux;
>        firefox-beta = linux;
>        firefox-beta-unwrapped = linux;
> +      firefox-devedition = linux;
> +      firefox-devedition-unwrapped = linux;
> +      firefox-esr = linux;
> +      firefox-esr-140-unwrapped = linux;

Whoops, I thought I removed these.
