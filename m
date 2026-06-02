From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 2.4.0 -> 2.4.1
Date: Tue, 02 Jun 2026 12:59:29 +0000
Message-ID: <526954.rc3341332543@nixpkgs.nixlore.dev>
In-Reply-To: <526954.patch.56d096ed9fcc@nixpkgs.nixlore.dev>
References: <526954@nixpkgs.nixlore.dev> <526954.patch.56d096ed9fcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526954#discussion_r3341332543
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
> @@ -14,22 +14,17 @@
> [...]
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-Y6scgbcwhg56SQ1DefNtdja+n89Gc5bJUHKHKn2EYwQ=";
> +    hash = "sha256-1+kliU3TfXhAz/vRh/UamTdcv8UIXrcF1q+Qy1jsjD4=";
>    };
>  
> -  patches = [
> -    # nftables: fix compilation on aarch64-linux; remove in 2.4.1
> -    ./nftables-aarch64-linux-compat.patch

Remove the patch.
