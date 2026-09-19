From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sat, 19 Sep 2026 20:48:28 +0000
Message-ID: <564824.rc4054665995@nixpkgs.nixlore.dev>
In-Reply-To: <564824.rc4052940890@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev> <564824.rc4052940890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#discussion_r4054665995
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -14,6 +15,17 @@
>    rust-jemalloc-sys,
>    versionCheckHook,
>  }:
> +let
> +  # Remember to update this list upon every release via <https://web.archive.org/save>.
> +  relaysList = rec {

I removed it.
