From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronet-go: 148.0.7778.96-1-unstable-2026-07-12 -> 150.0.7871.63-1
Date: Sat, 08 Aug 2026 03:49:08 +0000
Message-ID: <550267.rc3739900730@nixpkgs.nixlore.dev>
In-Reply-To: <550267.patch.8ea94e1db552@nixpkgs.nixlore.dev>
References: <550267@nixpkgs.nixlore.dev> <550267.patch.8ea94e1db552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550267#discussion_r3739900730
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
> @@ -44,6 +46,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      }
>    );
>  
> +  postPatch = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''

Fro simplicity it's okay to apply this to all platforms:

```suggestion
  postPatch = ''
```
