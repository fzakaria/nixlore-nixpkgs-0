From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd: unsafeDiscardReferences.out = true
Date: Wed, 11 Feb 2026 16:16:35 +0000
Message-ID: <489274.rc2794182410@nixpkgs.nixlore.dev>
In-Reply-To: <489274.patch.8446dfc3c92c@nixpkgs.nixlore.dev>
References: <489274@nixpkgs.nixlore.dev> <489274.patch.8446dfc3c92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489274#discussion_r2794182410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
> @@ -74,47 +74,59 @@ in
> [...]
> +
> +  dontUnpack = true;
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontInstall = true;
> +  dontFixup = true;
> +
> +  buildPhase = ''

```suggestion
  buildCommand = ''
```
