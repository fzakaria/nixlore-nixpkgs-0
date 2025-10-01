From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: add python3 to its environment
Date: Wed, 01 Oct 2025 10:29:24 +0000
Message-ID: <447649.rc2394115093@nixpkgs.nixlore.dev>
In-Reply-To: <447649.rc2393842135@nixpkgs.nixlore.dev>
References: <447649@nixpkgs.nixlore.dev> <447649.rc2393842135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447649#discussion_r2394115093
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
> @@ -1,12 +1,14 @@
>  {
> -  lib,

Ok. I noticed that `lib` and `stdenv` were at the top, but other than that the order seemed arbitrary to me. I just restored the original order.
