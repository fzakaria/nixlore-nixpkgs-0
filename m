From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: use copyDesktopItems for desktop entry installation
Date: Fri, 13 Nov 2026 22:52:18 +0000
Message-ID: <565437.rc4569576523@nixpkgs.nixlore.dev>
In-Reply-To: <565437.patch.5abe0ecf84c3@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev> <565437.patch.5abe0ecf84c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437#discussion_r4569576523
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
> @@ -115,31 +116,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          ];
>  
>          dontConfigure = true;
>          dontBuild = true;
>  
>          installPhase = ''
> +          runHook preInstall
>            mkdir -p $out/bin $out/data/alephone $out/share/applications

```suggestion
          mkdir -p $out/bin $out/data/alephone
```
