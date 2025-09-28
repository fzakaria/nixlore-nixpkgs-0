From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix tests issues
Date: Sun, 28 Sep 2025 08:41:14 +0000
Message-ID: <446589.rc2385061829@nixpkgs.nixlore.dev>
In-Reply-To: <446589.rc2384387255@nixpkgs.nixlore.dev>
References: <446589@nixpkgs.nixlore.dev> <446589.rc2384387255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2385061829
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -72,8 +72,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-JN4GVx5rBfNBLaMpLcKgyd+CyNDafz85BXUcfg5kDXQ=";
>    };
>  
> +  patches = [ ./fix-ldb-modules-path.patch ];

Hi,

I hesitated to split it in two because I thought it might not be very relevant.
Thank you for your advice.
And for your time in this PR.

Best Regards
