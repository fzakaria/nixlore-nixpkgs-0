From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksnip: remove /usr/bin in .desktop file
Date: Thu, 23 Jul 2026 14:17:24 +0000
Message-ID: <544387.rc3638819151@nixpkgs.nixlore.dev>
In-Reply-To: <544387.patch.42cf0fed7422@nixpkgs.nixlore.dev>
References: <544387@nixpkgs.nixlore.dev> <544387.patch.42cf0fed7422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544387#discussion_r3638819151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksnip/package.nix b/pkgs/by-name/ks/ksnip/package.nix
> @@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
>      qt6.qtsvg
>    ];
>  
> +  postInstall = ''

Can we already do that in postPatch to prevent that the file is used somewhere else in the build system?
