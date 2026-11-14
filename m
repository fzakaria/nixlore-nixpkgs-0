From: "colinxu2020" <colinxu2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: fix licenses
Date: Sat, 14 Nov 2026 06:45:28 +0000
Message-ID: <587622.rc4572032470@nixpkgs.nixlore.dev>
In-Reply-To: <587622.rc4566100257@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev> <587622.rc4566100257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622#discussion_r4572032470
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsmonster/package.nix b/pkgs/by-name/dn/dnsmonster/package.nix
> @@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
>      description = "Passive DNS Capture and Monitoring Toolkit";
>      homepage = "https://github.com/FenkoHQ/dnsmonster";
>      changelog = "https://github.com/FenkoHQ/dnsmonster/releases/tag/${finalAttrs.src.tag}";
> -    license = lib.licenses.gpl2Only;
> +    license = lib.licenses.gpl3Only;

Thanks, Resolved in 27c89e7.
