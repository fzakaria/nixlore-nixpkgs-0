From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksnip: remove /usr/bin in .desktop file
Date: Sat, 25 Jul 2026 12:15:05 +0000
Message-ID: <544387.rc3650147990@nixpkgs.nixlore.dev>
In-Reply-To: <544387.patch.42cf0fed7422@nixpkgs.nixlore.dev>
References: <544387@nixpkgs.nixlore.dev> <544387.patch.42cf0fed7422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544387#discussion_r3650147990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksnip/package.nix b/pkgs/by-name/ks/ksnip/package.nix
> @@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
>      qt6.qtsvg
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace $out/share/applications/org.ksnip.ksnip.desktop \

```suggestion
    substituteInPlace desktop/org.ksnip.ksnip.desktop \
```
