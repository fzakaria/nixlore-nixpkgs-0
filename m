From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircd-hybrid: 8.2.46 -> 8.2.47
Date: Fri, 01 May 2026 04:12:29 +0000
Message-ID: <511641.rc3172036755@nixpkgs.nixlore.dev>
In-Reply-To: <511641.rc3171419440@nixpkgs.nixlore.dev>
References: <511641@nixpkgs.nixlore.dev> <511641.rc3171419440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511641#discussion_r3172036755
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ircd-hybrid/package.nix b/pkgs/by-name/ir/ircd-hybrid/package.nix
> @@ -2,21 +2,23 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "ircd-hybrid";
> -  version = "8.2.46";
> +  version = "8.2.47";
>  
>    src = fetchurl {

thanks - fixed
