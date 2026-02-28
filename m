From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuralnote init
Date: Sat, 28 Feb 2026 20:30:01 +0000
Message-ID: <494890.rc2867858966@nixpkgs.nixlore.dev>
In-Reply-To: <494890.patch.cc1bc5970dbb@nixpkgs.nixlore.dev>
References: <494890@nixpkgs.nixlore.dev> <494890.patch.cc1bc5970dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494890#discussion_r2867858966
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neuralnote/package.nix b/pkgs/by-name/ne/neuralnote/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    xorg.libXcursor
> +    xorg.libXext
> +    xorg.libXinerama
> +    xorg.libXrender
> +    xorg.libXrandr
> +    xorg.libXdmcp
> +    xorg.libXtst
> +    stdenv.cc.cc.lib

```suggestion
    (lib.getLib stdenv.cc.cc)
```
