From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 2.6.3 -> 2.8.0
Date: Wed, 22 Oct 2025 02:35:41 +0000
Message-ID: <446721.rc2450249208@nixpkgs.nixlore.dev>
In-Reply-To: <446721.patch.bd25e53de06d@nixpkgs.nixlore.dev>
References: <446721@nixpkgs.nixlore.dev> <446721.patch.bd25e53de06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446721#discussion_r2450249208
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -53,282 +57,309 @@
> [...]
>    withNetfilter ? stdenv.hostPlatform.isLinux,
>    withNetworkViewer ? stdenv.hostPlatform.isLinux,
> +  withOtel ? true,
>    withSsl ? true,
>    withSystemdJournal ? stdenv.hostPlatform.isLinux,
>    withSystemdUnits ? stdenv.hostPlatform.isLinux,
>  }:
> -stdenv.mkDerivation (finalAttrs: {

Very large diff, might be good to split into a separate commit if it's a formatting change?
