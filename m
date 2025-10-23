From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 2.6.3 -> 2.8.0
Date: Thu, 23 Oct 2025 22:22:16 +0000
Message-ID: <446721.rc2457626489@nixpkgs.nixlore.dev>
In-Reply-To: <446721.rc2450249208@nixpkgs.nixlore.dev>
References: <446721@nixpkgs.nixlore.dev> <446721.rc2450249208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446721#discussion_r2457626489
X-GitHub-Login: rhoriguchi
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

Should now be easier to review
