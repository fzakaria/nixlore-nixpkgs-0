From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero-{cli,gui}: 0.18.4.3 -> 0.18.4.4
Date: Mon, 01 Dec 2025 08:31:57 +0000
Message-ID: <464844.rc2576107813@nixpkgs.nixlore.dev>
In-Reply-To: <464844.patch.1ec70d88935a@nixpkgs.nixlore.dev>
References: <464844@nixpkgs.nixlore.dev> <464844.patch.1ec70d88935a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464844#discussion_r2576107813
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monero-cli/package.nix b/pkgs/by-name/mo/monero-cli/package.nix
> @@ -57,7 +50,6 @@ stdenv.mkDerivation rec {
>      # manually install submodules
>      rmdir external/{supercop,trezor-common}
>      ln -sf ${supercop} external/supercop
> -    ln -sf ${trezor-common} external/trezor-common

And this one too. Also, it seems we can now build without `-fpermissive`.
