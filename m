From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 25 Sep 2025 10:59:30 +0000
Message-ID: <427528.rc2378674792@nixpkgs.nixlore.dev>
In-Reply-To: <427528.patch.abb06beb97f1@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.patch.abb06beb97f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2378674792
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -33,17 +33,13 @@ stdenv.mkDerivation rec {
> [...]
>        url = "https://w1.fi/cgit/hostap/patch/?id=c330b5820eefa8e703dbce7278c2a62d9c69166a";
>        hash = "sha256-5ti5OzgnZUFznjU8YH8Cfktrj4YBzsbbrEbNvec+ppQ=";
>      })
> -    (fetchpatch {
> -      name = "ensure-full-key-match";
> -      url = "https://git.w1.fi/cgit/hostap/patch/?id=1ce37105da371c8b9cf3f349f78f5aac77d40836";
> -      hash = "sha256-leCk0oexNBZyVK5Q5gR4ZcgWxa0/xt/aU+DssTa0UwE=";
> -    })

That patch looks useful. Whats the reason for the removal?
