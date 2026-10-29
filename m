From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: 0.18.5.1 -> 0.18.5.4 & monero-gui: 0.18.5.2 -> 0.18.5.4
Date: Thu, 29 Oct 2026 09:14:42 +0000
Message-ID: <580089.rc4410533889@nixpkgs.nixlore.dev>
In-Reply-To: <580089.patch.510ed3c3618f@nixpkgs.nixlore.dev>
References: <580089@nixpkgs.nixlore.dev> <580089.patch.510ed3c3618f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580089#discussion_r4410533889
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monero-cli/package.nix b/pkgs/by-name/mo/monero-cli/package.nix
> @@ -38,13 +39,14 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "monero-cli";
> -  version = "0.18.5.1";
> +  version = "0.18.5.4";

When updating monero-cli, please also always update monero-gui as well. The two packages share the source code and must be updated simultaneously to be consistent.
