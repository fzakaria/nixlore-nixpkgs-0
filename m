From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snort: 3.9.2.0 -> 3.9.6.0; libdaq: 3.0.19 -> 3.0.21
Date: Fri, 26 Sep 2025 06:16:28 +0000
Message-ID: <446220.rc2380986554@nixpkgs.nixlore.dev>
In-Reply-To: <446220.rc2380963791@nixpkgs.nixlore.dev>
References: <446220@nixpkgs.nixlore.dev> <446220.rc2380963791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446220#discussion_r2380986554
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snort/package.nix b/pkgs/by-name/sn/snort/package.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
>        aycanirican
>        brianmcgillion
>      ];
> -    changelog = "https://github.com/snort3/snort3/releases/tag/${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://github.com/snort3/snort3/blob/${finalAttrs.src.rev}/ChangeLog.md";

The original link was incorrect, as there is no CHANGELOG.md file, and the formatting was also problematic.
